// =====================================================================
// Capa de datos: Supabase (si está configurado) o modo local
// Todas las tablas se cargan en memoria (DB.t.<tabla>) al iniciar.
// =====================================================================
// RUT chileno: deja solo dígitos y K, valida dígito verificador (módulo 11)
const normRut = r => String(r || '').toUpperCase().replace(/[^0-9K]/g, '');
function rutValido(r) {
  if (!/^\d{7,8}[0-9K]$/.test(r)) return false;
  let s = 0, m = 2; for (let i = r.length - 2; i >= 0; i--) { s += +r[i] * m; m = m === 7 ? 2 : m + 1; }
  const dv = 11 - (s % 11); return r.slice(-1) === (dv === 11 ? '0' : dv === 10 ? 'K' : String(dv));
}
const fmtRut = r => { r = normRut(r); return r.length < 2 ? r : r.slice(0, -1).replace(/\B(?=(\d{3})+(?!\d))/g, '.') + '-' + r.slice(-1); };
const TABLES = ['lugares', 'activos', 'equipos', 'mantenciones', 'archivos', 'config', 'traslados', 'bajas', 'movimientos', 'novedades'];
const PK = { lugares: 'codigo', config: 'clave' };
const LS_KEY = 'planMantencion.v2';

const DB = {
  mode: 'local',
  sb: null,
  user: null,
  t: {},

  async init() {
    const c = window.APP_CONFIG || {};
    if (c.SUPABASE_URL && c.SUPABASE_ANON_KEY) {
      this.mode = 'supabase';
      await loadScript('https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2');
      this.sb = window.supabase.createClient(c.SUPABASE_URL, c.SUPABASE_ANON_KEY);
      const { data } = await this.sb.auth.getSession();
      this.user = data.session ? data.session.user : null;
    }
  },

  async login(usuario, password) {
    let email = String(usuario || '').trim();
    if (!email.includes('@')) {                      // RUT → correo vinculado
      const rut = normRut(email);
      if (!rutValido(rut)) { const e = new Error('RUT inválido'); e.code = 'rut'; throw e; }
      const { data, error } = await this.sb.rpc('email_por_rut', { p_rut: rut });
      if (error) throw error;
      if (!data) { const e = new Error('RUT no vinculado'); e.code = 'rut_nv'; throw e; }
      email = data;
    }
    const { data, error } = await this.sb.auth.signInWithPassword({ email, password });
    if (error) throw error;
    this.user = data.user;
  },
  async logout() {
    if (this.sb) await this.sb.auth.signOut();
    this.user = null;
  },

  async loadAll() {
    if (this.mode === 'local') {
      let raw = null;
      try { raw = localStorage.getItem(LS_KEY); } catch (e) { /* sin storage */ }
      if (raw) { this.t = JSON.parse(raw); }
      else { await this.resetLocal(); }
      TABLES.forEach(k => { if (!this.t[k]) this.t[k] = []; });
      return;
    }
    for (const tbl of TABLES) {
      let all = [], from = 0, step = 1000;
      while (true) {
        const { data, error } = await this.sb.from(tbl).select('*').range(from, from + step - 1);
        if (error) { if (tbl === 'bajas') { this.faltaBajas = true; break; } if (tbl === 'movimientos') { this.faltaMov = true; break; } if (tbl === 'novedades') { this.faltaNov = true; break; } throw error; }
        all = all.concat(data);
        if (data.length < step) break;
        from += step;
      }
      this.t[tbl] = all;
    }
  },

  async resetLocal() {
    const r = await fetch('data/seed.json');
    this.t = await r.json();
    this.saveLocal();
  },

  saveLocal() {
    if (this.mode !== 'local') return;
    try { localStorage.setItem(LS_KEY, JSON.stringify(this.t)); }
    catch (e) { toast('No se pudo guardar en este navegador (espacio lleno). Usa Supabase para archivos grandes.', 'error'); }
  },

  key(tbl) { return PK[tbl] || 'id'; },

  async insert(tbl, rows) {
    rows = Array.isArray(rows) ? rows : [rows];
    if (this.mode === 'local') {
      if (['mantenciones', 'archivos', 'traslados', 'bajas', 'movimientos', 'novedades'].includes(tbl)) {
        let max = this.t[tbl].reduce((m, r) => Math.max(m, r.id || 0), 0);
        rows.forEach(r => { r.id = ++max; });
      }
      rows.forEach(r => this.t[tbl].push({ ...r }));
      this.saveLocal();
      return rows;
    }
    const clean = rows.map(r => { const c = { ...r }; if (['mantenciones', 'archivos', 'traslados', 'bajas', 'movimientos', 'novedades'].includes(tbl) && c.id == null) delete c.id; return c; });
    const { data, error } = await this.sb.from(tbl).insert(clean).select();
    if (error) throw error;
    data.forEach(r => this.t[tbl].push(r));
    return data;
  },

  async update(tbl, id, patch) {
    const k = this.key(tbl);
    if (this.mode === 'supabase') {
      const { error } = await this.sb.from(tbl).update(patch).eq(k, id);
      if (error) throw error;
    }
    const row = this.t[tbl].find(r => r[k] === id);
    if (row) Object.assign(row, patch);
    // cascada de cambio de id (solo local; en Supabase lo hace "on update cascade")
    if (this.mode === 'local' && patch[k] && patch[k] !== id) cascadeLocal(tbl, id, patch[k]);
    this.saveLocal();
  },

  async upsert(tbl, row) {
    const k = this.key(tbl);
    if (this.mode === 'supabase') {
      const { error } = await this.sb.from(tbl).upsert(row);
      if (error) throw error;
    }
    const ex = this.t[tbl].find(r => r[k] === row[k]);
    if (ex) Object.assign(ex, row); else this.t[tbl].push({ ...row });
    this.saveLocal();
  },

  async remove(tbl, id) {
    const k = this.key(tbl);
    if (this.mode === 'supabase') {
      const { error } = await this.sb.from(tbl).delete().eq(k, id);
      if (error) throw error;
    }
    this.t[tbl] = this.t[tbl].filter(r => r[k] !== id);
    if (tbl === 'equipos') {
      this.t.traslados = (this.t.traslados || []).filter(x => x.equipo_id !== id);
      this.t.mantenciones = this.t.mantenciones.filter(m => m.equipo_id !== id);
      this.t.archivos = this.t.archivos.filter(a => a.equipo_id !== id);
    }
    if (tbl === 'activos') {
      this.t.equipos = this.t.equipos.filter(e => e.activo_id !== id);
      this.t.mantenciones = this.t.mantenciones.filter(m => m.activo_id !== id);
      this.t.archivos = this.t.archivos.filter(a => a.activo_id !== id);
    }
    this.saveLocal();
  },

  // ---- Archivos (fotos, datasheets, certificados, firma, logo)
  async uploadFile(file, folder) {
    const safe = file.name.normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/[^\w.\-]+/g, '_');
    const path = `${folder}/${Date.now()}_${safe}`;
    if (this.mode === 'local') {
      if (file.size > 1.5 * 1024 * 1024) throw new Error('En modo local los archivos deben pesar menos de 1,5 MB.');
      const dataUrl = await new Promise((ok, ko) => { const fr = new FileReader(); fr.onload = () => ok(fr.result); fr.onerror = ko; fr.readAsDataURL(file); });
      this.t._files = this.t._files || {};
      this.t._files[path] = dataUrl;
      this.saveLocal();
      return path;
    }
    const { error } = await this.sb.storage.from('archivos').upload(path, file, { upsert: false });
    if (error) throw error;
    return path;
  },

  // Sube un Blob ya preparado (por ejemplo una foto comprimida)
  async uploadBlob(path, blob, contentType) {
    if (this.mode === 'local') throw new Error('Para subir fotos masivamente hay que conectar Supabase.');
    const { error } = await this.sb.storage.from('archivos').upload(path, blob, { upsert: true, contentType });
    if (error) throw error;
    return path;
  },

  // URLs firmadas para muchas rutas a la vez (galerías)
  async fileUrls(paths) {
    const out = {};
    if (!paths.length) return out;
    if (this.mode === 'local') { paths.forEach(p => out[p] = (this.t._files || {})[p] || null); return out; }
    for (let i = 0; i < paths.length; i += 100) {
      const { data, error } = await this.sb.storage.from('archivos').createSignedUrls(paths.slice(i, i + 100), 3600);
      if (error) throw error;
      data.forEach(d => { if (d.signedUrl) out[d.path] = d.signedUrl; });
    }
    return out;
  },

  // Carga inicial: sube data/seed.json a Supabase cuando la base está vacía
  async seedSupabase(onProgress) {
    const r = await fetch('data/seed.json');
    const S = await r.json();
    const order = ['lugares', 'activos', 'equipos', 'mantenciones', 'config'];
    const total = order.reduce((s, t) => s + (S[t] || []).length, 0);
    let done = 0;
    const { count } = await this.sb.from('mantenciones').select('id', { count: 'exact', head: true });
    for (const t of order) {
      if (t === 'mantenciones' && count > 0) { done += (S[t] || []).length; continue; }
      const rows = (S[t] || []).map(x => { const c = { ...x }; if (t === 'mantenciones') delete c.id; return c; });
      for (let i = 0; i < rows.length; i += 500) {
        const chunk = rows.slice(i, i + 500);
        const q = (t === 'lugares' || t === 'config' || t === 'activos' || t === 'equipos')
          ? this.sb.from(t).upsert(chunk, { ignoreDuplicates: true })
          : this.sb.from(t).insert(chunk);
        const { error } = await q;
        if (error) throw new Error(`Cargando ${t}: ${error.message}`);
        done += chunk.length;
        if (onProgress) onProgress(done, total, t);
      }
    }
  },

  async fileUrl(path) {
    if (!path) return null;
    if (this.mode === 'local') return (this.t._files || {})[path] || null;
    const { data, error } = await this.sb.storage.from('archivos').createSignedUrl(path, 3600);
    if (error) return null;
    return data.signedUrl;
  },

  async removeFile(path) {
    if (!path) return;
    if (this.mode === 'local') { if (this.t._files) delete this.t._files[path]; this.saveLocal(); return; }
    await this.sb.storage.from('archivos').remove([path]);
  },

  cfg(k) { const r = this.t.config.find(c => c.clave === k); return r ? r.valor : null; },
  async setCfg(k, v) { await this.upsert('config', { clave: k, valor: v }); }
};

function cascadeLocal(tbl, oldId, newId) {
  const map = { activos: [['equipos', 'activo_id'], ['mantenciones', 'activo_id'], ['archivos', 'activo_id'], ['traslados', 'activo_id']],
                equipos: [['mantenciones', 'equipo_id'], ['archivos', 'equipo_id'], ['traslados', 'equipo_id']],
                lugares: [['activos', 'lugar'], ['equipos', 'lugar']] };
  (map[tbl] || []).forEach(([t, col]) => DB.t[t].forEach(r => { if (r[col] === oldId) r[col] = newId; }));
}

function loadScript(src) {
  return new Promise((ok, ko) => {
    if (document.querySelector(`script[src="${src}"]`)) return ok();
    const s = document.createElement('script');
    s.src = src; s.onload = ok; s.onerror = () => ko(new Error('No se pudo cargar ' + src));
    document.head.appendChild(s);
  });
}

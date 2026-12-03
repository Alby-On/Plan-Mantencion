// =====================================================================
// Plan de Mantención · aplicación (vanilla JS, sin compilación)
// =====================================================================
const C = window.APP_CONFIG || {};
const $ = (s, el = document) => el.querySelector(s);
const $$ = (s, el = document) => [...el.querySelectorAll(s)];
const esc = v => v == null ? '' : String(v).replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
const view = () => $('#view');

// ---------- fechas
const pad = n => String(n).padStart(2, '0');
const todayISO = () => { const d = new Date(); return `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())}`; };
const fmtD = iso => { if (!iso) return '—'; const [y, m, d] = String(iso).slice(0, 10).split('-'); return `${d}-${m}-${y}`; };
function addMonths(iso, n) {
  const [y, m, d] = iso.split('-').map(Number);
  const t = new Date(y, m - 1 + n, 1);
  const last = new Date(t.getFullYear(), t.getMonth() + 1, 0).getDate();
  t.setDate(Math.min(d, last));
  return `${t.getFullYear()}-${pad(t.getMonth() + 1)}-${pad(t.getDate())}`;
}
const daysTo = iso => Math.round((new Date(iso + 'T00:00:00') - new Date(todayISO() + 'T00:00:00')) / 86400000);
const MESES = { Mensual: 1, Semestral: 6, Anual: 12, Bienal: 24 };
const maxDate = arr => arr.reduce((m, x) => (!m || x.fecha > m) ? x.fecha : m, null);
const money = v => v == null || v === '' ? '' : '$' + Number(v).toLocaleString('es-CL');
const norm = s => String(s || '').normalize('NFD').replace(/[̀-ͯ]/g, '').toLowerCase();

// ---------- índices y cálculos
let IX = {};
const vivo = e => e.estado !== 'Dado de baja';
const eqVivos = () => DB.t.equipos.filter(vivo);
function reindex() {
  const t = DB.t;
  IX = { activo: {}, equipo: {}, eqBy: {}, eqAllBy: {}, mBy: {}, mByEq: {}, fBy: {}, calc: {}, bajaDe: {} };
  t.activos.forEach(a => { IX.activo[a.id] = a; IX.eqBy[a.id] = []; IX.eqAllBy[a.id] = []; IX.mBy[a.id] = []; });
  t.equipos.forEach(e => { IX.equipo[e.id] = e; (IX.eqAllBy[e.activo_id] = IX.eqAllBy[e.activo_id] || []).push(e); if (vivo(e)) (IX.eqBy[e.activo_id] = IX.eqBy[e.activo_id] || []).push(e); });
  [...(t.bajas || [])].sort((x, y) => x.fecha.localeCompare(y.fecha) || x.id - y.id).forEach(b => { if (b.equipo_id && !b.revertida) IX.bajaDe[b.equipo_id] = b; });
  t.mantenciones.forEach(m => {
    (IX.mBy[m.activo_id] = IX.mBy[m.activo_id] || []).push(m);
    if (m.equipo_id) (IX.mByEq[m.equipo_id] = IX.mByEq[m.equipo_id] || []).push(m);
  });
  t.activos.forEach(a => { IX.calc[a.id] = calcActivo(a); });
}
function estadoDe(dias, sinRec) {
  if (sinRec) return 'sin';
  if (dias == null) return 'sinfecha';
  if (dias < 0) return 'vencida';
  if (dias <= (C.DIAS_POR_VENCER || 30)) return 'porvencer';
  return 'aldia';
}
function calcActivo(a) {
  const ms = IX.mBy[a.id] || [];
  const esRecepcion = m => /^Revisión de recepción/.test(m.descripcion || '');
  const prevTodas = ms.filter(m => m.tipo !== 'Calibración');
  // la revisión de recepción de un equipo nuevo no "pone al día" al activo completo
  const prev = prevTodas.some(m => !esRecepcion(m)) ? prevTodas.filter(m => !esRecepcion(m)) : prevTodas;
  const ult = maxDate(prev);
  const ultM = ult ? prev.filter(m => m.fecha === ult).slice(-1)[0] : null;
  const prox = ult ? addMonths(ult, MESES[a.frecuencia] || 12) : null;
  const dias = prox ? daysTo(prox) : null;
  const r = { ult, ultM, prox, dias, estado: estadoDe(dias, a.sin_recepcion) };
  const eqCal = (IX.eqBy[a.id] || []).filter(e => e.calibracion);
  if (eqCal.length) {
    // calibración controlada por equipo (equipos etiquetados)
    r.calEq = eqCal.map(e => calEquipo(e, a, ms));
    const peor = [...r.calEq].sort((x, y) => (x.diasCal ?? -99999) - (y.diasCal ?? -99999))[0];
    Object.assign(r, { ultCal: peor.ultCal, proxCal: peor.proxCal, diasCal: peor.diasCal, estadoCal: a.sin_recepcion ? 'sin' : peor.estadoCal });
  } else if (a.calibracion) {
    const cal = ms.filter(m => m.tipo === 'Calibración');
    r.ultCal = maxDate(cal);
    r.proxCal = r.ultCal ? addMonths(r.ultCal, MESES[a.frecuencia_calib] || 12) : null;
    r.diasCal = r.proxCal ? daysTo(r.proxCal) : null;
    r.estadoCal = a.sin_recepcion ? 'sin' : (r.proxCal ? estadoDe(r.diasCal) : 'sinreg');
  }
  const eqs = IX.eqBy[a.id] || [];
  const activoLevel = prevTodas.filter(m => !m.equipo_id);
  r.nEq = eqs.length;
  r.eqAlDia = eqs.filter(e => {
    const u = maxDate(activoLevel.concat((IX.mByEq[e.id] || []).filter(m => m.tipo !== 'Calibración')));
    return u && daysTo(addMonths(u, MESES[a.frecuencia] || 12)) >= 0;
  }).length;
  return r;
}
function calEquipo(e, a, ms) {
  ms = ms || IX.mBy[e.activo_id] || [];
  const ultCal = maxDate(ms.filter(m => m.tipo === 'Calibración' && (m.equipo_id === e.id || !m.equipo_id)));
  const proxCal = ultCal ? addMonths(ultCal, MESES[(a || IX.activo[e.activo_id] || {}).frecuencia_calib] || 12) : null;
  const diasCal = proxCal ? daysTo(proxCal) : null;
  return { e, ultCal, proxCal, diasCal, estadoCal: proxCal ? estadoDe(diasCal) : 'sinreg' };
}
const EST = {
  vencida: ['Vencida', 'st-vencida'], porvencer: ['Por vencer', 'st-porvencer'], aldia: ['Al día', 'st-aldia'],
  sin: ['Sin recepción', 'st-sin'], sinfecha: ['Sin registro', 'st-sin'], sinreg: ['Sin registro', 'st-sin']
};
const chip = e => `<span class="chip ${EST[e][1]}">${EST[e][0]}</span>`;
const diasTxt = d => d == null ? '—' : (d < 0 ? `${d}` : `${d}`);
const lugarNombre = c => { const l = DB.t.lugares.find(x => x.codigo === c); return l && l.nombre ? `${c} · ${l.nombre}` : (c || '—'); };
const lugaresOrden = () => [...DB.t.lugares].sort((a, b) => (a.orden ?? 100) - (b.orden ?? 100) || a.codigo.localeCompare(b.codigo));
const carreras = a => [a.carrera_ar && 'AR', a.carrera_en && 'EN', a.carrera_me && 'ME'].filter(Boolean);
const AREAS = { EN: 'Área Energía', ME: 'Área Mecánica - Ruta Mecatrónica', AER: 'Área Automatización, Electrónica y Robótica' };
const AREA_CARPETA = { EN: ['Area Energia', 'Fichas tecnicas'], ME: ['Area Mecanica - Ruta Mecatronica', 'Fichas Tecnicas'], AER: ['Area Automatización y Robotica', 'Fichas de equipos'] };
const areaTags = arr => (arr || []).map(a => `<span class="tag area-${a}" title="${esc(AREAS[a] || a)}">${esc(a)}</span>`).join('');
const areaOpts = (sel, blank, extra) => opts(Object.entries(AREAS).concat(extra || []), sel, blank);
const tieneArea = (x, area) => area === 'none' ? !(x.areas || []).length : (x.areas || []).includes(area);
async function recalcAreasActivo(aid) {
  const set = new Set(); (IX.eqBy[aid] || DB.t.equipos.filter(e => e.activo_id === aid)).forEach(e => (e.areas || []).forEach(a => set.add(a)));
  const areas = Object.keys(AREAS).filter(a => set.has(a));
  const a = DB.t.activos.find(x => x.id === aid);
  if (a && JSON.stringify(a.areas || []) !== JSON.stringify(areas)) await DB.update('activos', aid, { areas });
}

// ---------- UI utilidades
function toast(msg, kind) {
  const t = document.createElement('div'); t.className = 'toast ' + (kind || ''); t.textContent = msg;
  $('#toasts').appendChild(t); setTimeout(() => t.remove(), kind === 'error' ? 6000 : 3000);
}
function openModal(html, onMount) {
  $('#modalCard').innerHTML = html; $('#modal').classList.remove('hidden');
  $$('[data-close]', $('#modalCard')).forEach(b => b.onclick = closeModal);
  if (onMount) onMount($('#modalCard'));
}
function closeModal() { $('#modal').classList.add('hidden'); $('#modalCard').innerHTML = ''; }
$('#modal').addEventListener('mousedown', e => { if (e.target.id === 'modal') closeModal(); });
document.addEventListener('keydown', e => { if (e.key === 'Escape') closeModal(); });
async function guard(fn) {
  try { await fn(); } catch (e) { console.error(e); toast(e.message || 'Error inesperado', 'error'); }
}
function opts(list, sel, blank) {
  return (blank !== undefined ? `<option value="">${esc(blank)}</option>` : '') +
    list.map(o => { const [v, l] = Array.isArray(o) ? o : [o, o]; return `<option value="${esc(v)}" ${String(v) === String(sel ?? '') ? 'selected' : ''}>${esc(l)}</option>`; }).join('');
}
const lugarOpts = sel => opts(lugaresOrden().map(l => [l.codigo, l.nombre ? `${l.codigo} · ${l.nombre}` : l.codigo]), sel, '— Sin lugar —');
function sortRows(rows, key, dir) {
  return rows.sort((a, b) => {
    let x = a[key], y = b[key];
    if (x == null && y == null) return 0; if (x == null) return 1; if (y == null) return -1;
    if (typeof x === 'string') return dir * x.localeCompare(y, 'es', { numeric: true });
    return dir * (x - y);
  });
}
function thSort(label, key, st, cls = '') {
  const arrow = st.key === key ? (st.dir > 0 ? ' ▲' : ' ▼') : '';
  return `<th class="sort ${cls}" data-sort="${key}">${label}${arrow}</th>`;
}
function bindSort(root, st, rerender) {
  $$('th[data-sort]', root).forEach(th => th.onclick = () => {
    const k = th.dataset.sort; st.dir = st.key === k ? -st.dir : 1; st.key = k; rerender();
  });
}

// ---------- router
const routes = {};
function go(h) { location.hash = h; }
async function render() {
  const h = location.hash.replace(/^#\/?/, '') || 'panel';
  const [name, ...args] = h.split('/').map(decodeURIComponent);
  $$('.nav a').forEach(a => a.classList.toggle('on', a.dataset.r === name || (name === 'activo' && a.dataset.r === 'plan') || (name === 'equipo' && a.dataset.r === 'equipos') || (name === 'imprimir' && !['acta', 'baja'].includes(args[0]) && a.dataset.r === 'fichas') || (name === 'imprimir' && args[0] === 'baja' && a.dataset.r === 'bajas') || (name === 'imprimir' && args[0] === 'acta' && a.dataset.r === 'traslados')));
  $('.side').classList.remove('open');
  document.body.classList.toggle('printing', name === 'imprimir');
  const fn = routes[name] || routes.panel;
  window.scrollTo(0, 0);
  await guard(() => fn(...args));
}
window.addEventListener('hashchange', render);

// =====================================================================
// PANEL
// =====================================================================
routes.panel = () => {
  const A = DB.t.activos, cnt = { vencida: 0, porvencer: 0, aldia: 0, sin: 0, sinfecha: 0 };
  A.forEach(a => cnt[IX.calc[a.id].estado]++);
  const cal = A.filter(a => a.calibracion);
  const calV = eqVivos().filter(e => e.calibracion && ['vencida', 'sinreg'].includes(calEquipo(e).estadoCal)).length;
  const calN = eqVivos().filter(e => e.calibracion).length;
  const tot = A.length || 1;
  const prox = A.map(a => ({ a, c: IX.calc[a.id] })).filter(x => x.c.dias != null && !x.a.sin_recepcion).sort((x, y) => x.c.dias - y.c.dias);
  const venc = prox.filter(x => x.c.dias < 0).slice(0, 8);
  const pv = prox.filter(x => x.c.dias >= 0 && x.c.dias <= (C.DIAS_POR_VENCER || 30)).slice(0, 8);
  const calEqAll = eqVivos().filter(e => e.calibracion).map(e => calEquipo(e)).sort((x, y) => (x.diasCal ?? -99999) - (y.diasCal ?? -99999));
  const calRows = calEqAll.slice(0, 8);
  const row = x => `<tr class="click" data-go="#/activo/${esc(x.a.id)}"><td class="nm">${esc(x.a.nombre)}<div class="muted mono">${esc(x.a.id)} · ${esc(x.a.lugar || '')}</div></td><td class="c">${fmtD(x.c.prox)}</td><td class="num">${diasTxt(x.c.dias)}</td></tr>`;
  const lugs = lugaresOrden().map(l => {
    const as = A.filter(a => a.lugar === l.codigo); if (!as.length) return '';
    const c = { vencida: 0, porvencer: 0, aldia: 0 }; as.forEach(a => { const e = IX.calc[a.id].estado; if (c[e] != null) c[e]++; });
    const n = as.length;
    return `<a class="lugrow" href="#/plan?lugar=${encodeURIComponent(l.codigo)}"><b>${esc(l.codigo)}</b>
      <div class="bar"><span style="width:${c.aldia / n * 100}%;background:var(--ok)"></span><span style="width:${c.porvencer / n * 100}%;background:#e2a400"></span><span style="width:${c.vencida / n * 100}%;background:var(--bad)"></span></div>
      <span class="muted num">${n} activos</span></a>`;
  }).join('');
  view().innerHTML = `
  <div class="head"><div><h1 class="title">Panel</h1><p class="sub">Estado del plan de mantención al ${fmtD(todayISO())}</p></div>
  <a class="btn primary" href="#/plan?estado=vencida">Ver vencidas</a></div>
  <div class="kpis">
    <a class="kpi" href="#/plan"><div class="n">${A.length}</div><div class="l">Activos</div></a>
    <a class="kpi" href="#/equipos"><div class="n">${eqVivos().length}</div><div class="l">Equipos</div></a>
    <a class="kpi bad" href="#/plan?estado=vencida"><div class="n">${cnt.vencida}</div><div class="l">Mantenciones vencidas</div></a>
    <a class="kpi warn" href="#/plan?estado=porvencer"><div class="n">${cnt.porvencer}</div><div class="l">Por vencer (${C.DIAS_POR_VENCER || 30} días)</div></a>
    <a class="kpi ok" href="#/plan?estado=aldia"><div class="n">${cnt.aldia}</div><div class="l">Al día</div></a>
    <a class="kpi bad" href="#/calibraciones"><div class="n">${calV}<span class="muted" style="font-size:15px"> / ${calN}</span></div><div class="l">Equipos con calibración vencida o sin registro</div></a>
  </div>
  <div class="card" style="margin-bottom:16px">
    <h2>Cumplimiento del plan</h2>
    <div class="bar" style="height:14px"><span style="width:${cnt.aldia / tot * 100}%;background:var(--ok)"></span><span style="width:${cnt.porvencer / tot * 100}%;background:#e2a400"></span><span style="width:${cnt.vencida / tot * 100}%;background:var(--bad)"></span><span style="width:${(cnt.sin + cnt.sinfecha) / tot * 100}%;background:#c9ccc6"></span></div>
    <div class="legend"><span><i class="dot" style="background:var(--ok)"></i>Al día ${cnt.aldia} (${Math.round(cnt.aldia / tot * 100)}%)</span><span><i class="dot" style="background:#e2a400"></i>Por vencer ${cnt.porvencer}</span><span><i class="dot" style="background:var(--bad)"></i>Vencidas ${cnt.vencida}</span><span><i class="dot" style="background:#c9ccc6"></i>Sin recepción o sin registro ${cnt.sin + cnt.sinfecha}</span></div>
  </div>
  <div class="grid g3">
    <div class="card"><h2>Vencidas (más atrasadas)</h2>${venc.length ? `<table class="tbl"><thead><tr><th>Activo</th><th class="c">Venció</th><th class="num">Días</th></tr></thead><tbody>${venc.map(row).join('')}</tbody></table>` : '<div class="empty">Nada vencido 🎉</div>'}</div>
    <div class="card"><h2>Próximas ${C.DIAS_POR_VENCER || 30} días</h2>${pv.length ? `<table class="tbl"><thead><tr><th>Activo</th><th class="c">Vence</th><th class="num">Días</th></tr></thead><tbody>${pv.map(row).join('')}</tbody></table>` : '<div class="empty">Sin mantenciones próximas</div>'}</div>
    <div class="card"><h2>Calibraciones <a class="muted" style="font-size:12.5px;font-weight:400" href="#/calibraciones">ver las ${calEqAll.length} →</a></h2>${calRows.length ? `<table class="tbl"><thead><tr><th>Equipo</th><th class="c">Próxima</th><th>Estado</th></tr></thead><tbody>${calRows.map(x => `<tr class="click" data-go="#/equipo/${esc(x.e.id)}"><td class="nm">${esc((IX.activo[x.e.activo_id] || {}).nombre || '')}<div class="muted mono">${esc(x.e.codigo_inventario || x.e.id)}</div></td><td class="c">${fmtD(x.proxCal)}</td><td>${chip(x.estadoCal)}</td></tr>`).join('')}</tbody></table>` : '<div class="empty">Ningún equipo etiquetado con calibración</div>'}</div>
  </div>
  <div class="card" style="margin-top:16px"><h2>Por lugar</h2>${lugs}</div>`;
  bindGo(view());
};
function bindGo(root) { $$('[data-go]', root).forEach(el => el.onclick = e => { if (e.target.closest('button,a,input')) return; go(el.dataset.go); }); }
function qparams() { const q = location.hash.split('?')[1] || ''; return Object.fromEntries(new URLSearchParams(q)); }

// =====================================================================
// PLAN DE MANTENCIÓN (por activo)
// =====================================================================
const planSt = { key: 'dias', dir: 1, q: '', lugar: '', estado: '', carrera: '', prio: '', cal: '', area: '' };
routes.plan = () => {
  const qp = qparams();
  if (Object.keys(qp).length) { Object.assign(planSt, { q: '', lugar: '', estado: '', carrera: '', prio: '', cal: '', area: '' }, qp); history.replaceState(null, '', '#/plan'); }
  view().innerHTML = `
  <div class="head"><div><h1 class="title">Plan de mantención</h1><p class="sub">Un registro por activo. La próxima fecha se calcula con la última mantención y la frecuencia.</p></div>
  </div>
  <div class="toolbar">
    <input type="search" id="fq" placeholder="Filtrar por nombre, ID o código" value="${esc(planSt.q)}">
    <select id="flugar">${lugarOpts(planSt.lugar).replace('— Sin lugar —', 'Todos los lugares')}</select>
    <select id="festado">${opts([['vencida', 'Vencidas'], ['porvencer', 'Por vencer'], ['aldia', 'Al día'], ['sin', 'Sin recepción'], ['sinfecha', 'Sin registro']], planSt.estado, 'Todos los estados')}</select>
    <select id="fcarrera">${opts([['ar', 'Automatización y Robótica'], ['en', 'Energía'], ['me', 'Mecatrónica']], planSt.carrera, 'Todas las carreras')}</select>
    <select id="fprio">${opts([['A', 'Prioridad A'], ['B', 'Prioridad B'], ['C', 'Prioridad C']], planSt.prio, 'Toda prioridad')}</select>
    <select id="farea">${areaOpts(planSt.area, 'Todas las áreas', [['none', 'Sin área asignada']])}</select>
    <select id="fcal">${opts([['1', 'Solo con calibración']], planSt.cal, 'Con y sin calibración')}</select>
  </div>
  <div id="planTbl"></div>`;
  const bind = (id, k) => $(id).oninput = e => { planSt[k] = e.target.value; drawPlan(); };
  bind('#fq', 'q'); bind('#flugar', 'lugar'); bind('#festado', 'estado'); bind('#fcarrera', 'carrera'); bind('#fprio', 'prio'); bind('#fcal', 'cal'); bind('#farea', 'area');
  drawPlan();
};
function planRows() {
  const q = norm(planSt.q);
  return DB.t.activos.filter(a => {
    const c = IX.calc[a.id];
    if (q && !norm(`${a.nombre} ${a.id} ${a.codigo_peoplesoft} ${a.especificacion}`).includes(q)) return false;
    if (planSt.lugar && a.lugar !== planSt.lugar) return false;
    if (planSt.estado && c.estado !== planSt.estado) return false;
    if (planSt.carrera && !a['carrera_' + planSt.carrera]) return false;
    if (planSt.prio && a.prioridad !== planSt.prio) return false;
    if (planSt.cal && !a.calibracion) return false;
    if (planSt.area && !tieneArea(a, planSt.area)) return false;
    return true;
  }).map(a => ({ ...a, ...IX.calc[a.id], _a: a }));
}
function drawPlan() {
  const rows = sortRows(planRows(), planSt.key, planSt.dir);
  const el = $('#planTbl');
  el.innerHTML = `<div class="tbl-wrap"><table class="tbl"><thead><tr>
    ${thSort('ID', 'id', planSt)}${thSort('Activo', 'nombre', planSt)}${thSort('Lugar', 'lugar', planSt)}${thSort('Frec.', 'frecuencia', planSt, 'hide-m')}${thSort('Prio.', 'prioridad', planSt, 'c hide-m')}
    ${thSort('Última', 'ult', planSt, 'c')}${thSort('Próxima', 'prox', planSt, 'c')}${thSort('Días', 'dias', planSt, 'num')}<th>Estado</th><th class="hide-m">Calibración</th>${thSort('Equipos', 'nEq', planSt, 'c hide-m')}<th></th>
  </tr></thead><tbody>
  ${rows.map(r => `<tr class="click" data-go="#/activo/${esc(r.id)}">
    <td class="mono">${esc(r.id)}</td>
    <td><div class="nm">${esc(r.nombre)}</div><div class="spec">${areaTags(r.areas)}${r.codigo_peoplesoft ? `<span class="mono">${esc(r.codigo_peoplesoft)}</span>` : ''}</div></td>
    <td>${esc(r.lugar || '—')}</td><td class="hide-m">${esc(r.frecuencia || '')}</td><td class="c hide-m">${esc(r.prioridad || '')}</td>
    <td class="c">${fmtD(r.ult)}</td><td class="c">${fmtD(r.prox)}</td><td class="num">${diasTxt(r.dias)}</td><td>${chip(r.estado)}</td>
    <td class="hide-m">${r.calibracion ? `${chip(r.estadoCal)}<div class="muted" style="font-size:11.5px">${fmtD(r.proxCal)}</div>` : '<span class="muted">No aplica</span>'}</td>
    <td class="c hide-m">${r.nEq ? `${r.eqAlDia}/${r.nEq}` : '0'}</td>
    <td><button class="btn sm" data-reg="${esc(r.id)}">Registrar</button></td></tr>`).join('')}
  </tbody></table>${rows.length ? '' : '<div class="empty">Sin resultados con estos filtros</div>'}</div>
  <div class="count">${rows.length} de ${DB.t.activos.length} activos · "Equipos" = equipos al día / total</div>`;
  bindSort(el, planSt, drawPlan); bindGo(el);
  $$('[data-reg]', el).forEach(b => b.onclick = () => mantForm({ activoId: b.dataset.reg }));
}

// =====================================================================
// INVENTARIO (por activo, sectorizado por lugar)
// =====================================================================
const invSt = { tab: '', q: '', key: 'nombre', dir: 1, area: '' };
routes.inventario = () => {
  const L = lugaresOrden().filter(l => eqVivos().some(e => e.lugar === l.codigo) || DB.t.activos.some(a => a.lugar === l.codigo));
  const total = eqVivos().length;
  view().innerHTML = `
  <div class="head"><div><h1 class="title">Inventario de activos</h1><p class="sub">Cantidad de equipos por activo. El inventario por lugar cuenta los equipos según su ubicación.</p></div>
  </div>
  <div class="tabs" id="invTabs"><button data-t="" class="${invSt.tab === '' ? 'on' : ''}">General<span class="cnt">${total}</span></button>
  ${L.map(l => `<button data-t="${esc(l.codigo)}" class="${invSt.tab === l.codigo ? 'on' : ''}">${esc(l.codigo)}<span class="cnt">${eqVivos().filter(e => e.lugar === l.codigo).length}</span></button>`).join('')}</div>
  <div class="toolbar"><input type="search" id="iq" placeholder="Filtrar activos" value="${esc(invSt.q)}"><select id="iarea">${areaOpts(invSt.area, 'Todas las áreas', [['none', 'Sin área asignada']])}</select></div>
  <div id="invTbl"></div>`;
  $$('#invTabs button').forEach(b => b.onclick = () => { invSt.tab = b.dataset.t; routes.inventario(); });
  $('#iq').oninput = e => { invSt.q = e.target.value; drawInv(); };
  $('#iarea').oninput = e => { invSt.area = e.target.value; drawInv(); };
  drawInv();
};
function invRows(lugar, area) {
  const q = norm(invSt.q); area = area === undefined ? invSt.area : area;
  return DB.t.activos.map(a => {
    const eqs = (IX.eqBy[a.id] || []).filter(e => (!lugar || e.lugar === lugar) && (!area || tieneArea(e, area)));
    const st = s => eqs.filter(e => e.estado === s).length;
    return { id: a.id, nombre: a.nombre, especificacion: a.especificacion, lugar: a.lugar, codigo: a.codigo_peoplesoft, cant: eqs.length,
      estandar: a.cantidad_estandar, necesaria: a.cantidad_necesaria, bueno: st('Bueno'), rep: st('Reparable'), malo: st('Malo'), baja: st('Dado de baja'),
      valor: a.valor_unitario_uf, _a: a };
  }).filter(r => ((lugar || area) ? r.cant > 0 : true) && (!q || norm(`${r.nombre} ${r.id} ${r.codigo}`).includes(q)));
}
function drawInv() {
  const rows = sortRows(invRows(invSt.tab), invSt.key, invSt.dir);
  const el = $('#invTbl');
  const sum = k => rows.reduce((s, r) => s + (Number(r[k]) || 0), 0);
  el.innerHTML = `<div class="tbl-wrap"><table class="tbl"><thead><tr>
   ${thSort('ID', 'id', invSt)}${thSort('Activo', 'nombre', invSt)}<th class="hide-m">Especificación técnica</th>${invSt.tab ? '' : thSort('Lugar', 'lugar', invSt)}
   ${thSort('Cantidad', 'cant', invSt, 'num')}${thSort('Estándar', 'estandar', invSt, 'num hide-m')}<th class="num">Bueno</th>
  </tr></thead><tbody>
  ${rows.map(r => `<tr class="click" data-go="#/activo/${esc(r.id)}"><td class="mono">${esc(r.id)}</td><td class="nm">${esc(r.nombre)}</td><td class="spec hide-m">${esc((r.especificacion || '').slice(0, 140))}</td>
   ${invSt.tab ? '' : `<td>${esc(r.lugar || '—')}</td>`}<td class="num"><b>${r.cant}</b></td><td class="num hide-m">${r.estandar ?? ''}</td>
   <td class="num">${r.bueno || ''}</td></tr>`).join('')}
  </tbody><tfoot><tr><td></td><td class="nm">Total</td><td class="hide-m"></td>${invSt.tab ? '' : '<td></td>'}<td class="num"><b>${sum('cant')}</b></td><td class="num hide-m">${sum('estandar')}</td><td class="num">${sum('bueno')}</td></tr></tfoot></table></div>
  <div class="count">${rows.length} activos${invSt.tab ? ' con equipos en ' + esc(lugarNombre(invSt.tab)) : ''}</div>`;
  bindSort(el, invSt, drawInv); bindGo(el);
}

// =====================================================================
// EQUIPOS (unidades)
// =====================================================================
const eqSt = { q: '', lugar: '', estado: '', datos: '', key: 'id', dir: 1, limit: 200, area: '' };
routes.equipos = () => {
  view().innerHTML = `
  <div class="head"><div><h1 class="title">Equipos</h1><p class="sub">Cada equipo físico con su ficha. Busca por serie, marca, modelo o código.</p></div><div class="toolbar" style="margin:0"><button class="btn" id="impF">Importar fotos…</button></div></div>
  <div class="toolbar">
    <input type="search" id="eq" placeholder="Serie, marca, modelo, código o activo" value="${esc(eqSt.q)}">
    <select id="el">${lugarOpts(eqSt.lugar).replace('— Sin lugar —', 'Todos los lugares')}</select>
    <select id="ee">${opts(['Bueno', 'Reparable', 'Malo', ['Dado de baja', 'Dados de baja']], eqSt.estado, 'En uso (todos los estados)')}</select>
    <select id="earea">${areaOpts(eqSt.area, 'Todas las áreas', [['none', 'Sin área asignada']])}</select>
    <select id="ed">${opts([['falta', 'Faltan datos (marca/modelo/serie)'], ['ok', 'Con datos completos'], ['cal', 'Con calibración (etiquetados)']], eqSt.datos, 'Todos')}</select>
  </div><div id="eqTbl"></div>`;
  $('#impF').onclick = () => importarFotos();
  const bind = (id, k) => $(id).oninput = e => { eqSt[k] = e.target.value; eqSt.limit = 200; drawEq(); };
  bind('#eq', 'q'); bind('#el', 'lugar'); bind('#ee', 'estado'); bind('#ed', 'datos'); bind('#earea', 'area');
  drawEq();
};
function filtrarEq() {
  const q = norm(eqSt.q);
  return DB.t.equipos.map(e => ({ ...e, activo: (IX.activo[e.activo_id] || {}).nombre })).filter(e => {
    if (q && !norm(`${e.id} ${e.activo} ${e.marca} ${e.modelo} ${e.serie} ${e.codigo_inventario}`).includes(q)) return false;
    if (eqSt.lugar && e.lugar !== eqSt.lugar) return false;
    if (eqSt.estado ? e.estado !== eqSt.estado : !vivo(e)) return false;
    if (eqSt.area && !tieneArea(e, eqSt.area)) return false;
    const full = e.marca && e.modelo && e.serie;
    if (eqSt.datos === 'falta' && full) return false;
    if (eqSt.datos === 'ok' && !full) return false;
    if (eqSt.datos === 'cal' && !e.calibracion) return false;
    return true;
  });
}
function drawEq() {
  let rows = filtrarEq();
  rows = sortRows(rows, eqSt.key, eqSt.dir);
  const el = $('#eqTbl'), shown = rows.slice(0, eqSt.limit);
  el.innerHTML = `<div class="tbl-wrap"><table class="tbl"><thead><tr>
   ${thSort('ID', 'id', eqSt)}${thSort('Activo', 'activo', eqSt)}${thSort('Marca', 'marca', eqSt)}${thSort('Modelo', 'modelo', eqSt)}${thSort('Serie', 'serie', eqSt)}
   ${thSort('Código', 'codigo_inventario', eqSt, 'hide-m')}${thSort('Lugar', 'lugar', eqSt)}${thSort('Estado', 'estado', eqSt, 'hide-m')}</tr></thead><tbody>
   ${shown.map(e => `<tr class="click" data-go="#/equipo/${esc(e.id)}"><td class="mono">${esc(e.id)}</td><td class="nm">${esc(e.activo)}${e.calibracion ? ' <span class="tag cal">Calibración</span>' : ''}</td>
   <td>${esc(e.marca || '—')}</td><td>${esc(e.modelo || '—')}</td><td class="mono">${esc(e.serie || '—')}</td><td class="mono hide-m">${esc(e.codigo_inventario || '')}</td><td>${esc(e.lugar || '—')}</td><td class="hide-m">${esc(e.estado || '')}</td></tr>`).join('')}
  </tbody></table>${rows.length ? '' : '<div class="empty">Sin resultados</div>'}</div>
  <div class="count">Mostrando ${shown.length} de ${rows.length} equipos ${rows.length > shown.length ? '<button class="btn sm" id="more">Mostrar más</button>' : ''}</div>`;
  bindSort(el, eqSt, drawEq); bindGo(el);
  if ($('#more')) $('#more').onclick = () => { eqSt.limit += 400; drawEq(); };
}

// =====================================================================
// DETALLE DE ACTIVO
// =====================================================================
routes.activo = id => {
  const a = IX.activo[id]; if (!a) { view().innerHTML = '<div class="empty">Activo no encontrado</div>'; return; }
  const c = IX.calc[id], eqs = IX.eqBy[id] || [];
  const ms = [...(IX.mBy[id] || [])].sort((x, y) => y.fecha.localeCompare(x.fecha));
  view().innerHTML = `
  <div class="crumb"><a href="#/plan">Plan de mantención</a> / ${esc(a.id)}</div>
  <div class="head"><div><h1 class="title">${esc(a.nombre)}</h1><p class="sub">${esc(lugarNombre(a.lugar))} · ${areaTags(a.areas) || 'sin área de entrega'} ${a.calibracion ? '<span class="tag cal">Calibración</span>' : ''}</p></div>
  <div class="toolbar" style="margin:0"><button class="btn" id="btnEdit">Editar activo</button><button class="btn" id="btnTras">Trasladar equipos</button><button class="btn primary" id="btnReg">Registrar mantención</button></div></div>
  <div class="grid g2">
    <div class="card"><h2>Estado</h2>
      <div class="stat">
        <div><span class="muted">Mantención</span><b>${chip(c.estado)}</b></div>
        <div><span class="muted">Última</span><b>${fmtD(c.ult)}</b></div>
        <div><span class="muted">Próxima</span><b>${fmtD(c.prox)}</b></div>
        <div><span class="muted">Días restantes</span><b>${diasTxt(c.dias)}</b></div>
        <div><span class="muted">Equipos al día</span><b>${c.eqAlDia} / ${c.nEq}</b></div>
      </div>
      ${a.calibracion ? `<div class="stat" style="margin-top:14px;padding-top:14px;border-top:1px solid var(--line)">
        <div><span class="muted">Calibración</span><b>${chip(c.estadoCal)}</b></div><div><span class="muted">Última</span><b>${fmtD(c.ultCal)}</b></div>
        <div><span class="muted">Próxima</span><b>${fmtD(c.proxCal)}</b></div><div><span class="muted">Frecuencia</span><b>${esc(a.frecuencia_calib || 'Anual')}</b></div></div>` : ''}
    </div>
    <div class="card"><h2>Datos del activo</h2><dl class="dl">
      <dt>ID</dt><dd class="mono">${esc(a.id)}</dd>
      <dt>Código PeopleSoft</dt><dd class="mono">${esc(a.codigo_peoplesoft || '—')}</dd>
      <dt>Frecuencia / prioridad</dt><dd>${esc(a.frecuencia || '—')} · ${esc(a.prioridad || '—')}</dd>
      <dt>Instructivo</dt><dd>${esc(a.instructivo || '—')}</dd>
      <dt>Cantidad estándar</dt><dd>${a.cantidad_estandar ?? '—'} ${a.cantidad_necesaria != null ? `· necesaria ${a.cantidad_necesaria}` : ''}</dd>
      <dt>Especificación</dt><dd>${esc(a.especificacion || '—')}</dd>
      ${a.asignaturas ? `<dt>Asignaturas</dt><dd style="white-space:pre-line">${esc(a.asignaturas)}</dd>` : ''}
      ${a.observaciones ? `<dt>Observaciones</dt><dd>${esc(a.observaciones)}</dd>` : ''}
    </dl></div>
  </div>
  <div class="card" style="margin-top:16px"><div class="head" style="margin-bottom:8px"><h2 style="margin:0">Equipos (${eqs.length})</h2>${(IX.eqAllBy[id] || []).length > eqs.length ? `<span class="muted">${(IX.eqAllBy[id] || []).length - eqs.length} dado(s) de baja: ${(IX.eqAllBy[id] || []).filter(x => !vivo(x)).map(x => `<a class="mono" href="#/equipo/${esc(x.id)}">${esc(x.id)}</a>`).join(', ')}</span>` : ''}</div>
    ${eqs.length ? `<div class="tbl-wrap"><table class="tbl"><thead><tr><th>ID</th><th>Marca</th><th>Modelo</th><th>Serie</th><th class="hide-m">Código</th><th>Lugar</th><th>Estado</th><th class="c">Última mant.</th></tr></thead><tbody>
    ${eqs.map(e => { const u = ultEquipo(e); return `<tr class="click" data-go="#/equipo/${esc(e.id)}"><td class="mono">${esc(e.id)}</td><td>${esc(e.marca || '—')}</td><td>${esc(e.modelo || '—')}</td><td class="mono">${esc(e.serie || '—')}</td><td class="mono hide-m">${esc(e.codigo_inventario || '')}</td><td>${esc(e.lugar || '—')}</td><td>${esc(e.estado || '')}</td><td class="c">${fmtD(u)}</td></tr>`; }).join('')}
    </tbody></table></div>` : '<div class="empty">Este activo no tiene equipos registrados</div>'}
  </div>
  <div class="card" style="margin-top:16px"><h2>Historial de mantenciones (${ms.length})</h2>${mantTable(ms, true)}</div>
  <div class="card" style="margin-top:16px"><div class="head" style="margin-bottom:8px"><h2 style="margin:0">Fotos y documentos</h2><button class="btn sm" data-up="activo">+ Subir</button></div><div id="files" class="files"></div></div>`;
  $('#btnEdit').onclick = () => activoForm(a);
  $('#btnReg').onclick = () => mantForm({ activoId: id });
  $('#btnTras').onclick = () => trasladoForm({ activoId: id });
  bindGo(view()); bindMant(view());
  drawFiles({ activo_id: id, equipo_id: null });
};
function ultEquipo(e) {
  const a = IX.activo[e.activo_id];
  const list = (IX.mBy[e.activo_id] || []).filter(m => m.tipo !== 'Calibración' && (!m.equipo_id || m.equipo_id === e.id));
  return maxDate(list);
}
function mantTable(ms, showEq) {
  if (!ms.length) return '<div class="empty">Sin mantenciones registradas</div>';
  return `<div class="tbl-wrap"><table class="tbl"><thead><tr><th class="c">Fecha</th><th>Tipo</th>${showEq ? '<th>Equipo</th>' : ''}<th>Descripción</th><th class="hide-m">Realizada por</th><th class="hide-m">Empresa</th><th class="hide-m">OC</th><th class="num hide-m">Costo</th><th></th></tr></thead><tbody>
  ${ms.map(m => `<tr><td class="c">${fmtD(m.fecha)}</td><td><span class="tag ${m.tipo === 'Calibración' ? 'cal' : ''}">${esc(m.tipo)}</span></td>
   ${showEq ? `<td class="mono">${m.equipo_id ? `<a href="#/equipo/${esc(m.equipo_id)}">${esc(m.equipo_id)}</a>` : '<span class="muted">Todo el activo</span>'}</td>` : ''}
   <td class="spec" style="color:var(--ink);white-space:pre-line">${esc(shortDesc(m.descripcion))}</td><td class="hide-m">${esc(m.realizada_por || '')}</td><td class="hide-m">${esc(m.empresa || '')}</td><td class="hide-m mono">${esc(m.orden_compra || '')}</td><td class="num hide-m">${money(m.costo)}</td>
   <td style="white-space:nowrap">${m.certificado_path ? `<button class="btn sm" data-cert="${esc(m.certificado_path)}">Certificado</button> ` : ''}<button class="btn sm" data-editm="${m.id}">Editar</button></td></tr>`).join('')}
  </tbody></table></div>`;
}
function shortDesc(d) {
  if (!d) return '';
  const chk = DB.cfg('checklist');
  if (chk && d.trim() === chk.trim()) return 'Mantención preventiva con checklist (REV-A, REV-B, REV-C, PRFG)';
  if (chk && d.trim().startsWith(chk.trim())) return 'Mantención preventiva con checklist (REV-A, REV-B, REV-C, PRFG)' + d.trim().slice(chk.trim().length).replace(/^\s*\n/, ' ');
  return d.length > 220 ? d.slice(0, 220) + '…' : d;
}
function bindMant(root) {
  $$('[data-editm]', root).forEach(b => b.onclick = () => { const m = DB.t.mantenciones.find(x => String(x.id) === b.dataset.editm); mantForm({ activoId: m.activo_id, edit: m }); });
  $$('[data-cert]', root).forEach(b => b.onclick = () => guard(async () => { const u = await DB.fileUrl(b.dataset.cert); if (u) window.open(u, '_blank'); else toast('No se encontró el archivo', 'error'); }));
}

// =====================================================================
// DETALLE DE EQUIPO
// =====================================================================
routes.equipo = id => {
  const e = IX.equipo[id]; if (!e) { view().innerHTML = '<div class="empty">Equipo no encontrado</div>'; return; }
  const a = IX.activo[e.activo_id] || {};
  const ms = mantDeEquipo(e).sort((x, y) => y.fecha.localeCompare(x.fecha));
  view().innerHTML = `
  <div class="crumb"><a href="#/equipos">Equipos</a> / <a href="#/activo/${esc(a.id)}">${esc(a.nombre)}</a> / ${esc(e.id)}</div>
  <div class="head"><div><h1 class="title">${esc(a.nombre)} <span class="muted mono" style="font-size:15px">${esc(e.id)}</span></h1>
  <p class="sub">${esc([e.marca, e.modelo].filter(Boolean).join(' ') || 'Marca y modelo sin registrar')} · Serie ${esc(e.serie || '—')}</p></div>
  <div class="toolbar" style="margin:0"><button class="btn" id="btnEdit">Editar</button><a class="btn" href="#/imprimir/equipo/${esc(id)}">Ver ficha</a>${vivo(e) ? `<button class="btn" id="btnTras">Trasladar</button><a class="btn" href="#/bajas/${esc(id)}">Dar de baja</a><button class="btn primary" id="btnReg">Registrar mantención</button>` : `<button class="btn" id="btnRev">Revertir baja</button>`}</div></div>
  ${vivo(e) ? '' : (() => { const b = IX.bajaDe[e.id]; return `<div class="card" style="margin-bottom:16px;border-left:4px solid #b3261e"><b>Equipo dado de baja</b>${b ? ` el ${fmtD(b.fecha)} · Motivo: ${esc(b.motivo)}${b.documento ? ' · Doc. ' + esc(b.documento) : ''} · <a href="#/imprimir/baja/${esc(b.lote)}">Acta de baja</a>` : ''}<div class="muted">No aparece en el plan, el inventario ni en las exportaciones. Su historial se conserva.</div></div>`; })()}
  <div class="grid g2">
    <div class="card"><h2>Ficha del equipo</h2><dl class="dl">
      <dt>Activo</dt><dd><a href="#/activo/${esc(a.id)}">${esc(a.nombre)}</a></dd>
      <dt>Marca / modelo</dt><dd>${esc(e.marca || '—')} · ${esc(e.modelo || '—')}</dd>
      <dt>N° de serie</dt><dd class="mono">${esc(e.serie || '—')}</dd>
      <dt>Código inventario</dt><dd class="mono">${esc(e.codigo_inventario || '—')}</dd>
      <dt>Código proyecto</dt><dd class="mono">${esc(e.codigo_proyecto || '—')}</dd>
      <dt>${esc(DB.cfg('etiqueta_fecha') || 'Fecha de llegada')}</dt><dd>${fmtD(e.fecha_llegada)}</dd>
      <dt>Lugar</dt><dd>${esc(lugarNombre(e.lugar))}</dd>
      <dt>Áreas de entrega</dt><dd>${(e.areas || []).length ? (e.areas || []).map(a => `<span class="tag area-${a}">${esc(AREAS[a] || a)}</span>`).join(' ') : '<span class="muted">Sin área asignada</span>'}</dd>
      <dt>Estado</dt><dd>${esc(e.estado || '—')}</dd>
      <dt>Calibración</dt><dd>${e.calibracion ? (() => { const c = calEquipo(e, a); return `<span class="tag cal">Equipo etiquetado</span> ${esc(a.frecuencia_calib || 'Anual')} · última ${fmtD(c.ultCal)} · próxima ${fmtD(c.proxCal)} ${chip(c.estadoCal)}`; })() : 'No aplica'}</dd>
      ${e.observaciones ? `<dt>Observaciones</dt><dd>${esc(e.observaciones)}</dd>` : ''}
    </dl></div>
    <div class="card"><div class="head" style="margin-bottom:8px"><h2 style="margin:0">Fotos y documentos</h2><button class="btn sm" data-up="equipo">+ Subir</button></div><div id="files" class="files"></div></div>
  </div>
  <div class="card" style="margin-top:16px"><h2>Historial de traslados</h2>${trasTable((DB.t.traslados || []).filter(t => t.equipo_id === id), false)}</div>
  <div class="card" style="margin-top:16px"><h2>Mantenciones y calibraciones (${ms.length})</h2>
   <p class="muted" style="margin-top:-6px">Incluye las registradas a este equipo y las registradas a todo el activo.</p>${mantTable(ms, true)}</div>`;
  $('#btnEdit').onclick = () => equipoForm(e);
  const mvs = (DB.t.movimientos || []).filter(m => (m.equipo_ids || []).includes(id)).sort((x, y) => y.fecha_egreso.localeCompare(x.fecha_egreso));
  if (mvs.length) view().insertAdjacentHTML('beforeend', `<div class="card" style="margin-top:16px"><h2>Egresos de la sede (${mvs.length})</h2><table class="tbl"><thead><tr><th class="c">Egreso</th><th class="c">Ingreso</th><th>Responsable</th><th>Observaciones</th><th>Guía</th></tr></thead><tbody>${mvs.map(m => `<tr><td class="c">${fmtD(m.fecha_egreso)}</td><td class="c">${m.fecha_ingreso ? fmtD(m.fecha_ingreso) : '<span class="chip st-porvencer">Fuera</span>'}</td><td>${esc(m.responsable)}</td><td>${esc(m.observaciones || '')}</td><td>${esc(m.guia_numero || '')}</td></tr>`).join('')}</tbody></table></div>`);
  if (vivo(e)) {
    $('#btnReg').onclick = () => mantForm({ activoId: e.activo_id, equipoId: id });
    $('#btnTras').onclick = () => trasladoForm({ activoId: e.activo_id, equipoIds: [id] });
  } else $('#btnRev').onclick = () => revertirBaja(e);
  bindTras(view());
  bindMant(view());
  drawFiles({ activo_id: e.activo_id, equipo_id: id });
};
const mantDeEquipo = e => (IX.mBy[e.activo_id] || []).filter(m => !m.equipo_id || m.equipo_id === e.id);

// ---------- archivos: fotos (galería) y documentos
const IMG_RE = /\.(jpe?g|jfif|png|webp|gif|bmp)$/i;
const isFoto = f => f.tipo === 'Foto';
function filesOf(scope) {
  const all = DB.t.archivos.filter(f => f.activo_id === scope.activo_id);
  if (!scope.equipo_id) return { propios: all, delActivo: [] };
  return { propios: all.filter(f => f.equipo_id === scope.equipo_id), delActivo: all.filter(f => !f.equipo_id) };
}
async function drawFiles(scope) {
  const box = $('#files'); if (!box) return;
  const { propios, delActivo } = filesOf(scope);
  const fotosP = propios.filter(isFoto), docsP = propios.filter(f => !isFoto(f));
  const fotosA = delActivo.filter(isFoto), docsA = delActivo.filter(f => !isFoto(f));
  const urls = await DB.fileUrls([...fotosP, ...fotosA].map(f => f.path)).catch(() => ({}));
  const grid = (list, label) => list.length ? `<div class="gal-title">${label} <span class="muted">(${list.length})</span></div><div class="gal">${list.map(f =>
    `<button class="thumb" data-foto="${f.id}" title="${esc(f.nombre)}">${urls[f.path] ? `<img loading="lazy" src="${urls[f.path]}" alt="">` : '<span class="muted">…</span>'}${!scope.equipo_id && f.equipo_id ? `<span class="badge">${esc(f.equipo_id.split('-').pop())}</span>` : ''}</button>`).join('')}</div>` : '';
  const docs = (list, label) => list.length ? `<div class="gal-title">${label} <span class="muted">(${list.length})</span></div><div class="files">${list.map(f =>
    `<div class="file"><span class="tag">${esc(f.tipo)}</span><a href="#" data-open="${esc(f.path)}">${esc(f.nombre)}</a>${f.equipo_id && !scope.equipo_id ? `<span class="mono muted">${esc(f.equipo_id)}</span>` : ''}<button class="btn sm danger" data-del="${f.id}">Quitar</button></div>`).join('')}</div>` : '';
  const html = scope.equipo_id
    ? grid(fotosP, 'Fotos de este equipo') + docs(docsP, 'Documentos de este equipo') + grid(fotosA, 'Fotos del activo') + docs(docsA, 'Documentos del activo')
    : grid(fotosP, 'Fotos') + docs(docsP, 'Documentos');
  box.innerHTML = html || '<div class="muted">Sin archivos. Sube fotos, datasheets, manuales o certificados, o usa "Importar fotos" en Configuración.</div>';
  $$('[data-open]', box).forEach(a => a.onclick = ev => { ev.preventDefault(); guard(async () => { const u = await DB.fileUrl(a.dataset.open); if (!u) return toast('Archivo no disponible', 'error'); window.open(u, '_blank'); }); });
  $$('[data-del]', box).forEach(b => b.onclick = () => guard(async () => {
    if (!confirm('¿Quitar este archivo? No se puede deshacer.')) return;
    const f = DB.t.archivos.find(x => String(x.id) === b.dataset.del);
    await DB.removeFile(f.path); await DB.remove('archivos', f.id); reindex(); drawFiles(scope); toast('Archivo quitado');
  }));
  $$('[data-foto]', box).forEach(b => b.onclick = () => fotoModal(b.dataset.foto, urls, scope));
  const up = $('[data-up]'); if (up) up.onclick = () => openModal(`<h2>Subir archivos</h2><div class="form">
    <label>Tipo<select name="tipo">${opts(['Foto', 'Datasheet', 'Manual', 'Certificado', 'Otro'])}</select></label>
    <label>Archivos<input type="file" name="file" multiple required></label>
    <p class="muted full" style="margin:0">Las fotos se comprimen automáticamente antes de subir.</p></div>
    <div class="form-actions"><button class="btn" data-close>Cancelar</button><button class="btn primary" id="okUp">Subir</button></div>`, card => {
      $('#okUp', card).onclick = () => guard(async () => {
        const files = [...$('[name=file]', card).files]; if (!files.length) return toast('Elige al menos un archivo', 'error');
        const tipoSel = $('[name=tipo]', card).value;
        $('#okUp', card).disabled = true;
        for (const file of files) {
          const esImg = IMG_RE.test(file.name);
          const tipo = esImg ? 'Foto' : (tipoSel === 'Foto' ? 'Otro' : tipoSel);
          let path;
          if (esImg && DB.mode === 'supabase') {
            const blob = await comprimirFoto(file);
            path = `fotos/${scope.activo_id}/${Date.now()}_${slug(file.name)}.jpg`;
            await DB.uploadBlob(path, blob, blob.type || 'image/jpeg');
          } else path = await DB.uploadFile(file, scope.equipo_id || scope.activo_id);
          await DB.insert('archivos', { activo_id: scope.activo_id, equipo_id: scope.equipo_id, tipo, nombre: file.name, path });
        }
        closeModal(); reindex(); drawFiles(scope); toast(files.length > 1 ? `${files.length} archivos subidos` : 'Archivo subido');
      });
    });
}
function fotoModal(id, urls, scope) {
  const f = DB.t.archivos.find(x => String(x.id) === String(id)); if (!f) return;
  const eqs = IX.eqBy[f.activo_id] || [];
  openModal(`<div class="head" style="margin-bottom:10px"><h2 style="margin:0">${esc(f.nombre)}</h2><button class="btn sm" data-close>Cerrar</button></div>
    <div class="lightbox"><img src="${urls[f.path] || ''}" alt=""></div>
    <div class="form" style="margin-top:14px">
      <label>Esta foto pertenece a<select id="mv">${opts([['', 'Todo el activo (' + ((IX.activo[f.activo_id] || {}).nombre || '') + ')']].concat(eqs.map(e => [e.id, `${e.id} · ${[e.marca, e.modelo, e.serie && 'S/N ' + e.serie].filter(Boolean).join(' · ')}`])), f.equipo_id || '')}</select></label>
      <div style="display:flex;gap:8px;align-items:flex-end;justify-content:flex-end"><button class="btn danger" id="del">Quitar foto</button><button class="btn primary" id="save">Guardar</button></div>
    </div>`, card => {
      $('#save', card).onclick = () => guard(async () => { await DB.update('archivos', f.id, { equipo_id: $('#mv', card).value || null }); closeModal(); reindex(); drawFiles(scope); toast('Foto actualizada'); });
      $('#del', card).onclick = () => guard(async () => { if (!confirm('¿Quitar esta foto? No se puede deshacer.')) return; await DB.removeFile(f.path); await DB.remove('archivos', f.id); closeModal(); reindex(); drawFiles(scope); toast('Foto quitada'); });
    });
}
const slug = s => String(s).normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/[^\w.\-]+/g, '_').slice(-120);
async function comprimirFoto(file, max = 1600, q = 0.82) {
  if (/\.(jpe?g|jfif)$/i.test(file.name) && file.size < 350 * 1024) return file;
  let bmp;
  try { bmp = await createImageBitmap(file, { imageOrientation: 'from-image' }); }
  catch (e) { throw new Error('Formato de imagen no soportado: ' + file.name); }
  const k = Math.min(1, max / Math.max(bmp.width, bmp.height));
  const c = document.createElement('canvas'); c.width = Math.round(bmp.width * k); c.height = Math.round(bmp.height * k);
  const ctx = c.getContext('2d'); ctx.fillStyle = '#fff'; ctx.fillRect(0, 0, c.width, c.height); ctx.drawImage(bmp, 0, 0, c.width, c.height);
  bmp.close && bmp.close();
  const blob = await new Promise(ok => c.toBlob(ok, 'image/jpeg', q));
  if (!blob) throw new Error('No se pudo comprimir ' + file.name);
  return (blob.size > file.size && /\.(jpe?g|jfif)$/i.test(file.name)) ? file : blob;
}

// ---------- importador masivo de fotos desde la carpeta Mantencion
let CARPETAS = null;
async function carpetas() { if (!CARPETAS) { try { CARPETAS = await (await fetch('data/carpetas.json')).json(); } catch (e) { CARPETAS = {}; } } return CARPETAS; }
const digits = s => String(s || '').replace(/\D/g, '');
const core = d => d.replace(/^20?0*/, '');
function dice(a, b) {
  const bg = s => { const o = []; for (let i = 0; i < s.length - 1; i++) o.push(s.slice(i, i + 2)); return o; };
  const A = bg(a), B = bg(b); if (!A.length || !B.length) return 0;
  const m = new Map(); A.forEach(x => m.set(x, (m.get(x) || 0) + 1)); let n = 0;
  B.forEach(x => { const c = m.get(x); if (c) { n++; m.set(x, c - 1); } }); return 2 * n / (A.length + B.length);
}
function buscarActivo(sala, folder, map) {
  const key = `${sala}|${folder}`;
  if (map[key] && IX.activo[map[key]]) return map[key];
  const nf = norm(folder).replace(/\s+/g, ' ').trim();
  const ex = DB.t.activos.find(a => norm(a.nombre).replace(/[^a-z0-9]+/g, ' ').trim() === nf.replace(/[^a-z0-9]+/g, ' ').trim());
  if (ex) return ex.id;
  let best = null, bs = 0;
  DB.t.activos.forEach(a => { const s = dice(nf, norm(a.nombre)); if (s > bs) { bs = s; best = a.id; } });
  return bs >= 0.82 ? best : null;
}
function buscarEquipo(activoId, stem, subs) {
  const eqs = IX.eqBy[activoId] || [];
  const d = digits(stem);
  if (d.length >= 5) {
    const hit = eqs.filter(e => { const c = digits(e.codigo_inventario); return c && (c === d || (core(c).length >= 4 && core(c) === core(d))); });
    if (hit.length === 1) return hit[0].id;
  }
  for (const sub of subs) {
    const toks = norm(sub).split(/[^a-z0-9]+/).filter(t => t.length >= 4 && !/^(maqueta|fotos|equipo|modulo|para|con)$/.test(t));
    if (!toks.length) continue;
    const hit = eqs.filter(e => { const em = norm(`${e.marca || ''} ${e.modelo || ''}`); return toks.some(t => em.includes(t)); });
    if (hit.length === 1) return hit[0].id;
  }
  return null;
}
async function importarFotos() {
  if (DB.mode !== 'supabase') return toast('Para importar fotos hay que conectar Supabase (ver README).', 'error');
  openModal(`<h2>Importar fotos desde la carpeta Mantencion</h2>
    <p>Elige tu carpeta <b>Mantencion</b> (la que tiene las salas adentro). La web busca las carpetas <b>"1.- Fotos"</b> de cada activo, comprime las fotos y las sube. Los PDF de esas carpetas se suben como documentos. Tus archivos originales no se modifican.</p>
    <label class="btn primary" style="margin-top:6px">Elegir carpeta…<input type="file" id="dir" webkitdirectory directory multiple hidden></label>
    <div id="imp" style="margin-top:16px"></div>
    <div class="form-actions"><button class="btn" data-close id="cerrar">Cerrar</button></div>`, card => {
      $('#dir', card).onchange = ev => guard(() => analizar([...ev.target.files], card));
    });
}
async function analizar(files, card) {
  const map = await carpetas();
  const ya = new Set(DB.t.archivos.map(f => f.origen).filter(Boolean));
  const plan = [], sinActivo = new Map(); let omitidos = 0, repetidos = 0;
  for (const file of files) {
    const parts = (file.webkitRelativePath || file.name).split('/');
    const i = parts.findIndex(p => /^1\.-\s*fotos/i.test(p.trim()));
    if (i < 2) continue;
    const esImg = IMG_RE.test(file.name), esPdf = /\.pdf$/i.test(file.name);
    if (!esImg && !esPdf) { omitidos++; continue; }
    const sala = parts[i - 2], folder = parts[i - 1], subs = parts.slice(i + 1, -1);
    const origen = parts.slice(i - 2).join('/');
    if (ya.has(origen)) { repetidos++; continue; }
    const activoId = buscarActivo(sala, folder, map);
    if (!activoId) { sinActivo.set(`${sala} / ${folder}`, (sinActivo.get(`${sala} / ${folder}`) || 0) + 1); continue; }
    const stem = file.name.replace(/\.[^.]+$/, '');
    const equipoId = esImg ? buscarEquipo(activoId, stem, subs) : null;
    plan.push({ file, activoId, equipoId, origen, tipo: esImg ? 'Foto' : 'Datasheet', nombre: subs.length ? subs.join(' / ') + ' / ' + file.name : file.name });
  }
  const box = $('#imp', card);
  const nF = plan.filter(p => p.tipo === 'Foto').length, nP = plan.length - nF, nEq = plan.filter(p => p.equipoId).length;
  const nA = new Set(plan.map(p => p.activoId)).size;
  const mb = plan.reduce((s, p) => s + p.file.size, 0) / 1048576;
  if (!plan.length) { box.innerHTML = `<div class="empty">No encontré fotos nuevas para subir.${repetidos ? ` ${repetidos} ya estaban subidas.` : ''} Revisa que elegiste la carpeta Mantencion.</div>`; return; }
  box.innerHTML = `<div class="card" style="background:#fafbf9">
    <div class="stat"><div><span class="muted">Fotos</span><b>${nF}</b></div><div><span class="muted">PDF</span><b>${nP}</b></div><div><span class="muted">Activos</span><b>${nA}</b></div><div><span class="muted">Asignadas a un equipo</span><b>${nEq}</b></div><div><span class="muted">Tamaño original</span><b>${mb.toFixed(0)} MB</b></div></div>
    ${repetidos ? `<p class="muted">${repetidos} archivos ya estaban subidos y se saltan.</p>` : ''}
    ${omitidos ? `<p class="muted">${omitidos} archivos de otro tipo (correos, Excel, videos) se omiten.</p>` : ''}
    ${sinActivo.size ? `<details><summary><b>${[...sinActivo.values()].reduce((a, b) => a + b, 0)} archivos en ${sinActivo.size} carpetas que no calzan con ningún activo</b> (no se suben)</summary><ul>${[...sinActivo].map(([k, v]) => `<li>${esc(k)} (${v})</li>`).join('')}</ul></details>` : ''}
    <p class="muted">Las demás fotos quedan como "fotos del activo". Después puedes moverlas a un equipo puntual.</p>
    <button class="btn primary" id="go">Subir ${plan.length} archivos</button></div>`;
  $('#go', card).onclick = () => guard(() => subir(plan, card));
}
async function subir(plan, card) {
  const box = $('#imp', card);
  $('#cerrar', card).disabled = true;
  window.onbeforeunload = () => 'Se están subiendo fotos';
  let i = 0, ok = 0, kb = 0; const errores = [];
  box.innerHTML = `<div class="prog"><div class="prog-bar"><span id="pb"></span></div><div id="pt" class="muted" style="margin-top:6px"></div></div>`;
  const pb = $('#pb', card), pt = $('#pt', card);
  const paso = () => { pb.style.width = (i / plan.length * 100).toFixed(1) + '%'; };
  async function uno(p) {
    try {
      let blob = p.file, ext = (p.file.name.match(/\.[^.]+$/) || ['.bin'])[0].toLowerCase(), type = p.file.type || 'application/octet-stream';
      if (p.tipo === 'Foto') { blob = await comprimirFoto(p.file); ext = '.jpg'; type = 'image/jpeg'; }
      const path = `fotos/${p.activoId}/${slug(p.origen.replace(/\.[^.]+$/, ''))}${ext}`;
      await DB.uploadBlob(path, blob, type);
      await DB.insert('archivos', { activo_id: p.activoId, equipo_id: p.equipoId, tipo: p.tipo, nombre: p.nombre, path, origen: p.origen });
      ok++; kb += blob.size / 1024;
    } catch (e) { errores.push(`${p.origen}: ${e.message || e}`); }
    i++; paso();
    pt.textContent = `Subiendo ${i} de ${plan.length} · ${(IX.activo[p.activoId] || {}).nombre || ''}`;
  }
  const cola = [...plan];
  await Promise.all(Array.from({ length: 3 }, async () => { while (cola.length) await uno(cola.shift()); }));
  window.onbeforeunload = null;
  $('#cerrar', card).disabled = false;
  reindex();
  box.innerHTML = `<div class="card" style="background:#fafbf9"><h2>Listo</h2>
    <p><b>${ok}</b> archivos subidos (${(kb / 1024).toFixed(0)} MB después de comprimir).</p>
    ${errores.length ? `<details open><summary><b>${errores.length} no se pudieron subir</b> (puedes volver a importar: se saltan los ya subidos)</summary><ul>${errores.slice(0, 200).map(e => `<li class="mono" style="font-size:12px">${esc(e)}</li>`).join('')}</ul></details>` : ''}</div>`;
}

// =====================================================================
// FORMULARIOS
// =====================================================================
function activoForm(a) {
  const nuevo = !a; a = a || { frecuencia: 'Anual', frecuencia_calib: 'Anual' };
  openModal(`<h2>${nuevo ? 'Nuevo activo' : 'Editar activo ' + esc(a.id)}</h2>
  <form class="form" id="f">
    <label class="full">Nombre del activo<input name="nombre" required value="${esc(a.nombre)}"></label>
    <label class="full">Especificación técnica<textarea name="especificacion">${esc(a.especificacion)}</textarea></label>
    <label>Código PeopleSoft<input name="codigo_peoplesoft" value="${esc(a.codigo_peoplesoft)}"></label>
    <label>Lugar<select name="lugar">${lugarOpts(a.lugar)}</select></label>
    <label>Frecuencia de mantención<select name="frecuencia">${opts(['Semestral', 'Anual', 'Mensual'], a.frecuencia)}</select></label>
    <label>Prioridad<select name="prioridad">${opts(['A', 'B', 'C'], a.prioridad, '—')}</select></label>
    <label>Instructivo<input name="instructivo" value="${esc(a.instructivo)}" list="instrList"><datalist id="instrList">${opts(['Area Energía', 'Area Automatización y Robótica', 'Area Mecánica (Mecatrónica)', 'No incluido en instructivo'])}</datalist></label>
    <label>Frecuencia de calibración<select name="frecuencia_calib">${opts(['Semestral', 'Anual', 'Bienal'], a.frecuencia_calib)}</select></label>
    <div class="full checks"><label><input type="checkbox" name="calibracion" ${a.calibracion ? 'checked' : ''}> Lleva calibración</label>
      <label><input type="checkbox" name="carrera_ar" ${a.carrera_ar ? 'checked' : ''}> Automatización y Robótica</label>
      <label><input type="checkbox" name="carrera_en" ${a.carrera_en ? 'checked' : ''}> Energía</label>
      <label><input type="checkbox" name="carrera_me" ${a.carrera_me ? 'checked' : ''}> Mecatrónica</label>
      <label><input type="checkbox" name="sin_recepcion" ${a.sin_recepcion ? 'checked' : ''}> Sin recepción</label></div>
    <label>Cantidad estándar<input type="number" name="cantidad_estandar" value="${a.cantidad_estandar ?? ''}"></label>
    <label>Cantidad necesaria<input type="number" name="cantidad_necesaria" value="${a.cantidad_necesaria ?? ''}"></label>
    <label>Valor unitario (UF c/IVA)<input type="number" step="0.01" name="valor_unitario_uf" value="${a.valor_unitario_uf ?? ''}"></label>
    ${nuevo ? '<label>Crear equipos (cantidad)<input type="number" name="_n" value="1" min="0"></label>' : '<span></span>'}
    ${nuevo ? `<div class="full"><label style="margin-bottom:4px">Áreas de entrega (se aplican a los equipos que se creen)</label><div class="checks">${Object.entries(AREAS).map(([k, v]) => `<label><input type="checkbox" name="area" value="${k}"> ${esc(v)}</label>`).join('')}</div></div>` : ''}
    <label class="full">Asignaturas<textarea name="asignaturas" style="min-height:50px">${esc(a.asignaturas)}</textarea></label>
    <label class="full">Observaciones<textarea name="observaciones" style="min-height:50px">${esc(a.observaciones)}</textarea></label>
  </form>
  <div class="form-actions">${nuevo ? '' : '<button class="btn danger" id="del" style="margin-right:auto">Eliminar activo</button>'}<button class="btn" data-close>Cancelar</button><button class="btn primary" id="ok">Guardar</button></div>`, card => {
    $('#ok', card).onclick = () => guard(async () => {
      const f = $('#f', card); if (!f.reportValidity()) return;
      const fd = new FormData(f), r = {};
      ['nombre', 'especificacion', 'codigo_peoplesoft', 'lugar', 'frecuencia', 'prioridad', 'instructivo', 'frecuencia_calib', 'asignaturas', 'observaciones'].forEach(k => r[k] = (fd.get(k) || '').trim() || null);
      ['calibracion', 'carrera_ar', 'carrera_en', 'carrera_me', 'sin_recepcion'].forEach(k => r[k] = fd.get(k) === 'on');
      ['cantidad_estandar', 'cantidad_necesaria', 'valor_unitario_uf'].forEach(k => r[k] = fd.get(k) === '' ? null : Number(fd.get(k)));
      if (nuevo) {
        const n = Math.max(0, ...DB.t.activos.map(x => parseInt(String(x.id).replace(/\D/g, '')) || 0)) + 1;
        r.id = 'A-' + String(n).padStart(3, '0');
        await DB.insert('activos', r);
        const k = parseInt(fd.get('_n')) || 0;
        const ar = fd.getAll('area');
        if (k) await DB.insert('equipos', Array.from({ length: k }, (_, i) => ({ id: `${r.id}-${String(i + 1).padStart(2, '0')}`, activo_id: r.id, lugar: r.lugar, estado: 'Bueno', areas: ar })));
        if (ar.length) await DB.update('activos', r.id, { areas: ar });
        closeModal(); reindex(); toast('Activo creado'); go('#/activo/' + r.id);
      } else {
        await DB.update('activos', a.id, r); closeModal(); reindex(); toast('Activo actualizado'); render();
      }
    });
    if (!nuevo) $('#del', card).onclick = () => guard(async () => {
      if (!confirm(`¿Eliminar el activo "${a.nombre}" con sus ${(IX.eqBy[a.id] || []).length} equipos y todo su historial? No se puede deshacer.`)) return;
      await DB.remove('activos', a.id); closeModal(); reindex(); toast('Activo eliminado'); go('#/plan');
    });
  });
}

function equipoForm(e, activoId) {
  const nuevo = !e; const a = IX.activo[nuevo ? activoId : e.activo_id];
  e = e || { activo_id: activoId, lugar: a.lugar, estado: 'Bueno', areas: [...(a.areas || [])] };
  openModal(`<h2>${nuevo ? 'Agregar equipo a ' + esc(a.nombre) : 'Editar equipo ' + esc(e.id)}</h2>
  <form class="form" id="f">
    <label>Marca<input name="marca" value="${esc(e.marca)}"></label>
    <label>Modelo<input name="modelo" value="${esc(e.modelo)}"></label>
    <label>N° de serie<input name="serie" value="${esc(e.serie)}"></label>
    <label>Código inventario (PeopleSoft u otro)<input name="codigo_inventario" value="${esc(e.codigo_inventario)}"></label>
    <label>Código proyecto<input name="codigo_proyecto" value="${esc(e.codigo_proyecto)}"></label>
    <label>${esc(DB.cfg('etiqueta_fecha') || 'Fecha de llegada')}<input type="date" name="fecha_llegada" value="${esc(e.fecha_llegada || '')}"></label>
    <label>Lugar<select name="lugar">${lugarOpts(e.lugar)}</select></label>
    <label>Estado<select name="estado" ${vivo(e) ? '' : 'disabled'}>${opts(vivo(e) ? ['Bueno', 'Reparable', 'Malo'] : ['Dado de baja'], e.estado)}</select>${vivo(e) ? '' : '<span class="muted" style="font-size:12px">Para reactivarlo usa "Revertir baja"</span>'}</label>
    <div class="full checks"><label><input type="checkbox" name="calibracion" ${e.calibracion ? 'checked' : ''}> Requiere calibración (equipo etiquetado con fecha de calibración)</label></div>
    <div class="full"><label style="margin-bottom:4px">Áreas de entrega</label><div class="checks">${Object.entries(AREAS).map(([k, v]) => `<label><input type="checkbox" name="area" value="${k}" ${(e.areas || []).includes(k) ? 'checked' : ''}> ${esc(v)}</label>`).join('')}</div></div>
    ${nuevo ? '' : `<label class="full">Activo al que pertenece<select name="activo_id">${opts(DB.t.activos.map(x => [x.id, `${x.id} · ${x.nombre}`]), e.activo_id)}</select></label>`}
    <label class="full">Observaciones<textarea name="observaciones" style="min-height:50px">${esc(e.observaciones)}</textarea></label>
    ${nuevo ? `<div class="full checks"><label><input type="checkbox" name="_ini" checked> Registrar revisión de recepción (mantención preventiva inicial con la fecha de llegada) para que entre al plan desde hoy</label></div>` : ''}
  </form>
  <div class="form-actions">${nuevo ? '' : '<button class="btn danger" id="del" style="margin-right:auto">Eliminar equipo</button>'}<button class="btn" data-close>Cancelar</button><button class="btn primary" id="ok">Guardar</button></div>`, card => {
    $('#ok', card).onclick = () => guard(async () => {
      const fd = new FormData($('#f', card)), r = {};
      ['marca', 'modelo', 'serie', 'codigo_inventario', 'codigo_proyecto', 'fecha_llegada', 'lugar', 'estado', 'observaciones'].forEach(k => r[k] = (fd.get(k) || '').trim() || null);
      if (!nuevo && !vivo(e)) r.estado = 'Dado de baja';
      r.calibracion = fd.get('calibracion') === 'on';
      r.areas = fd.getAll('area');
      if (nuevo) {
        const ex = IX.eqAllBy[a.id] || [];
        const n = Math.max(0, ...ex.map(x => parseInt(String(x.id).split('-').pop()) || 0)) + 1;
        r.id = `${a.id}-${String(n).padStart(2, '0')}`; r.activo_id = a.id;
        await DB.insert('equipos', r);
        if (fd.get('_ini') === 'on') await DB.insert('mantenciones', { activo_id: a.id, equipo_id: r.id, fecha: r.fecha_llegada || todayISO(), tipo: 'Preventiva',
          descripcion: 'Revisión de recepción del equipo (ingreso al inventario).\n' + (DB.cfg('checklist') || ''), realizada_por: DB.cfg('responsable') || null, empresa: 'INTERNO' });
        reindex(); await recalcAreasActivo(a.id); closeModal(); reindex(); toast('Equipo agregado: ya está en el inventario, el plan y tiene su ficha'); go('#/equipo/' + r.id);
      } else {
        const nuevoActivo = fd.get('activo_id');
        if (nuevoActivo && nuevoActivo !== e.activo_id) {
          r.activo_id = nuevoActivo;
          const ex = IX.eqAllBy[nuevoActivo] || [];
          r.id = `${nuevoActivo}-${String(Math.max(0, ...ex.map(x => parseInt(String(x.id).split('-').pop()) || 0)) + 1).padStart(2, '0')}`;
          // mover también su historial propio
          for (const m of (IX.mByEq[e.id] || [])) await DB.update('mantenciones', m.id, { activo_id: nuevoActivo });
        }
        await DB.update('equipos', e.id, r); reindex(); await recalcAreasActivo(r.activo_id || e.activo_id); if (r.activo_id && r.activo_id !== e.activo_id) await recalcAreasActivo(e.activo_id); closeModal(); reindex(); toast('Equipo actualizado');
        if (r.id && r.id !== e.id) go('#/equipo/' + r.id); else render();
      }
    });
    if (!nuevo) $('#del', card).onclick = () => guard(async () => {
      if (!confirm(`¿Eliminar el equipo ${e.id} y su historial propio? Si solo salió de uso, mejor cambia su estado a "Dado de baja".`)) return;
      const aid = e.activo_id; await DB.remove('equipos', e.id); closeModal(); reindex(); toast('Equipo eliminado'); go('#/activo/' + aid);
    });
  });
}

const PLANTILLAS = () => ({
  checklist: DB.cfg('checklist') || 'Inspección realizada-Mantención Preventiva',
  calibracion: 'Ajuste y calibración de equipo con entrega de certificado propio.',
  correctiva: 'Mantención Correctiva\n' + (DB.cfg('checklist') || '').split('\n').slice(1).join('\n'),
  libre: ''
});
function mantForm({ activoId, equipoId, edit }) {
  const a = IX.activo[activoId], eqs = IX.eqBy[activoId] || [];
  const m = edit || { fecha: todayISO(), tipo: 'Preventiva', realizada_por: DB.cfg('responsable') || '', empresa: 'INTERNO' };
  const P = PLANTILLAS();
  const plantillaIni = edit ? (Object.keys(P).find(k => P[k] && P[k].trim() === (m.descripcion || '').trim()) || 'libre') : 'checklist';
  let scope = edit ? (edit.equipo_id ? 'one' : 'activo') : (equipoId ? 'one' : 'all');
  openModal(`<h2>${edit ? 'Editar mantención' : 'Registrar mantención'}</h2>
  <p class="muted" style="margin-top:-8px">${esc(a.id)} · ${esc(a.nombre)}${equipoId ? ` · equipo ${esc(equipoId)}` : ''}</p>
  <form class="form" id="f">
    <label>Fecha<input type="date" name="fecha" required value="${esc(m.fecha)}"></label>
    <label>Tipo<div class="seg" id="seg">${['Preventiva', 'Correctiva', 'Calibración'].map(t => `<button type="button" data-t="${t}" class="${m.tipo === t ? 'on' : ''}">${t}</button>`).join('')}</div></label>
    <label class="full">Plantilla de descripción<select name="plantilla">${opts([['checklist', 'Preventiva con checklist (REV-A, REV-B, REV-C, PRFG)'], ['correctiva', 'Correctiva con checklist'], ['calibracion', 'Ajuste y calibración con certificado'], ['libre', 'Texto libre']], plantillaIni)}</select></label>
    <label class="full">Descripción de la actividad<textarea name="descripcion" style="min-height:120px">${esc(edit ? m.descripcion : P.checklist)}</textarea></label>
    <label>Realizada por<input name="realizada_por" value="${esc(m.realizada_por)}" list="porList"><datalist id="porList">${opts([DB.cfg('responsable') || '', 'Servicio técnico externo', 'Alumno ayudante'].filter(Boolean))}</datalist></label>
    <label>Empresa<input name="empresa" value="${esc(m.empresa)}"></label>
    <label>Orden de compra<input name="orden_compra" value="${esc(m.orden_compra)}"></label>
    <label>Costo ($)<input type="number" name="costo" value="${m.costo ?? ''}"></label>
    <label class="full" id="certBox">Certificado (PDF o imagen)${m.certificado_path ? ' · ya tiene uno adjunto, sube otro para reemplazarlo' : ''}<input type="file" name="cert" accept=".pdf,image/*"></label>
    ${edit ? '' : `<div class="full"><label style="margin-bottom:6px">Aplicar a</label>
      <div class="seg" id="scope">${equipoId ? '<button type="button" data-s="one">Solo este equipo</button>' : ''}<button type="button" data-s="all">Equipos seleccionados</button><button type="button" data-s="activo">Activo completo (sin detalle por equipo)</button></div>
      <div class="eqlist" id="eqlist" style="margin-top:8px">${eqs.length ? `<label><input type="checkbox" id="chkAll" checked> <b>Todos (${eqs.length})</b></label>` + eqs.map(e => `<label><input type="checkbox" name="eq" value="${esc(e.id)}" checked> <span class="mono">${esc(e.id)}</span> ${esc([e.marca, e.modelo, e.serie && 'S/N ' + e.serie].filter(Boolean).join(' · ') || '')}</label>`).join('') : '<span class="muted">Este activo no tiene equipos: se registrará al activo completo.</span>'}</div></div>`}
  </form>
  <div class="form-actions">${edit ? '<button class="btn danger" id="del" style="margin-right:auto">Eliminar</button>' : ''}<button class="btn" data-close>Cancelar</button><button class="btn primary" id="ok">Guardar</button></div>`, card => {
    let tipo = m.tipo;
    const desc = $('[name=descripcion]', card), pl = $('[name=plantilla]', card);
    const setTipo = t => {
      tipo = t; $$('#seg button', card).forEach(b => b.classList.toggle('on', b.dataset.t === t));
      $('#certBox', card).style.display = t === 'Calibración' ? '' : 'none';
      if (!edit) {
        const map = { Preventiva: 'checklist', Correctiva: 'correctiva', 'Calibración': 'calibracion' };
        pl.value = map[t]; desc.value = P[map[t]];
        if (t === 'Calibración' && $('[name=empresa]', card).value === 'INTERNO') { $('[name=empresa]', card).value = ''; $('[name=realizada_por]', card).value = 'Servicio técnico externo'; }
        if (t !== 'Calibración' && !$('[name=empresa]', card).value) { $('[name=empresa]', card).value = 'INTERNO'; $('[name=realizada_por]', card).value = DB.cfg('responsable') || ''; }
      }
    };
    $$('#seg button', card).forEach(b => b.onclick = () => setTipo(b.dataset.t));
    $('#certBox', card).style.display = tipo === 'Calibración' ? '' : 'none';
    pl.onchange = () => { desc.value = P[pl.value]; };
    const setScope = s => { scope = s; $$('#scope button', card).forEach(b => b.classList.toggle('on', b.dataset.s === s)); if ($('#eqlist', card)) $('#eqlist', card).style.display = s === 'all' ? '' : 'none'; };
    if (!edit) { $$('#scope button', card).forEach(b => b.onclick = () => setScope(b.dataset.s)); setScope(eqs.length ? scope : 'activo'); }
    const ca = $('#chkAll', card); if (ca) ca.onchange = () => $$('[name=eq]', card).forEach(x => x.checked = ca.checked);
    $('#ok', card).onclick = () => guard(async () => {
      const f = $('#f', card); if (!f.reportValidity()) return;
      const fd = new FormData(f);
      const base = { activo_id: activoId, fecha: fd.get('fecha'), tipo, descripcion: desc.value.trim() || null, realizada_por: (fd.get('realizada_por') || '').trim() || null,
        empresa: (fd.get('empresa') || '').trim() || null, orden_compra: (fd.get('orden_compra') || '').trim() || null, costo: fd.get('costo') === '' ? null : Number(fd.get('costo')) };
      $('#ok', card).disabled = true;
      const file = fd.get('cert');
      if (file && file.size && tipo === 'Calibración') base.certificado_path = await DB.uploadFile(file, `certificados/${activoId}`);
      if (edit) {
        await DB.update('mantenciones', edit.id, base);
      } else {
        let targets = [];
        if (scope === 'one') targets = [equipoId];
        else if (scope === 'all' && eqs.length) targets = $$('[name=eq]:checked', card).map(x => x.value);
        if (scope === 'all' && eqs.length && !targets.length) { $('#ok', card).disabled = false; return toast('Selecciona al menos un equipo', 'error'); }
        const rows = targets.length ? targets.map(id => ({ ...base, equipo_id: id })) : [{ ...base, equipo_id: null }];
        await DB.insert('mantenciones', rows);
        toast(rows.length > 1 ? `Mantención registrada en ${rows.length} equipos` : 'Mantención registrada');
      }
      closeModal(); reindex(); render();
    });
    if (edit) $('#del', card).onclick = () => guard(async () => {
      if (!confirm('¿Eliminar este registro de mantención? No se puede deshacer.')) return;
      if (edit.certificado_path) await DB.removeFile(edit.certificado_path);
      await DB.remove('mantenciones', edit.id); closeModal(); reindex(); toast('Registro eliminado'); render();
    });
  });
}

// =====================================================================
// ENTREGA POR ÁREA: fichas Word (.docx) en carpetas, igual que en SharePoint
// =====================================================================
async function vendor(src, glob) { if (!window[glob]) await loadScript(src); return window[glob]; }
async function bufDe(path) {
  const u = await DB.fileUrl(path); if (!u) return null;
  const r = await fetch(u); if (!r.ok) return null;
  const blob = await r.blob();
  let w = 300, h = 100;
  try { const bm = await createImageBitmap(blob); w = bm.width; h = bm.height; bm.close && bm.close(); } catch (e) { }
  return { data: new Uint8Array(await blob.arrayBuffer()), w, h };
}
const LOGO_DEF = 'img/logo-ficha.png';
async function logoUrl() { return (await DB.fileUrl(DB.cfg('logo')).catch(() => null)) || LOGO_DEF; }
async function bufLogo() {
  const b = DB.cfg('logo') ? await bufDe(DB.cfg('logo')).catch(() => null) : null;
  if (b) return b;
  const blob = await fetch(LOGO_DEF).then(r => r.ok ? r.blob() : null).catch(() => null); if (!blob) return null;
  let w = 382, h = 60; try { const bm = await createImageBitmap(blob); w = bm.width; h = bm.height; } catch (e) { }
  return { data: new Uint8Array(await blob.arrayBuffer()), w, h };
}
function rutaFicha(e, area) {
  const base = area && AREA_CARPETA[area] ? AREA_CARPETA[area][0] : 'Sin area';
  const o = (e.observaciones || '').match(/^Ficha original:\s*([^/]+)\/([^/]+)\/(.+)$/);
  const limpia = t => String(t).replace(/[\\/:*?"<>|]+/g, '-').replace(/\s+/g, ' ').trim();
  let sala, act, file;
  if (o) { sala = o[1].replace(/^(\d+\.-\s*)LUM$/i, '$1TUM'); act = o[2]; file = o[3].replace(/\.docx?$/i, ''); }
  else { const l = lugaresOrden().findIndex(x => x.codigo === e.lugar); sala = `${l >= 0 ? l : 99}.- ${e.lugar || 'SIN LUGAR'}`; act = (IX.activo[e.activo_id] || {}).nombre || e.activo_id; file = e.codigo_inventario || e.id; }
  return `${limpia(base)}/${limpia(sala)}/${limpia(act)}/${limpia(file)}.docx`;
}
function fichaDocx(D, e, firma, logo) {
  const { Document, Paragraph, Table, TableRow, TableCell, TextRun, WidthType, AlignmentType, ImageRun, BorderStyle, ShadingType, VerticalAlign, TableLayoutType, Header } = D;
  const a = IX.activo[e.activo_id] || {};
  const F = { font: 'Calibri', size: 18 };
  const B = { style: BorderStyle.SINGLE, size: 4, color: '000000' }, NB = { style: BorderStyle.NONE, size: 0, color: 'FFFFFF' };
  const borders = { top: B, bottom: B, left: B, right: B }, noBorders = { top: NB, bottom: NB, left: NB, right: NB };
  const paras = (t, o = {}) => String(t ?? '').split('\n').map(line => new Paragraph({ alignment: o.align, children: [new TextRun({ ...F, text: line, bold: !!o.bold, size: o.size || F.size })] }));
  const cell = (t, o = {}) => new TableCell({ children: paras(t, o), columnSpan: o.span, rowSpan: o.rows, width: o.dxa ? { size: o.dxa, type: WidthType.DXA } : undefined,
    shading: o.shade ? { type: ShadingType.CLEAR, color: 'auto', fill: 'D9D9D9' } : undefined, borders: o.nob ? noBorders : borders, verticalAlign: VerticalAlign.CENTER,
    margins: { top: 50, bottom: 50, left: 90, right: 90 } });
  const tbl = (rows, cols) => new Table({ width: { size: 10300, type: WidthType.DXA }, columnWidths: cols, layout: TableLayoutType.FIXED, rows });
  const C2 = [3100, 7200], C4 = [1850, 3300, 1850, 3300], C6 = [1250, 1250, 4200, 1300, 1250, 1050];
  const gap = () => new Paragraph({ children: [new TextRun({ ...F, text: '' })] });
  const fecha = iso => iso ? fmtD(iso).replace(/-/g, '/') : '';
  const ms = mantDeEquipo(e).sort((x, y) => x.fecha.localeCompare(y.fecha));
  const na = v => (v == null || v === '') ? 'NO APLICA' : String(v);
  const hist = [
    new TableRow({ children: [cell('FECHA DE REALIZACIÓN\n(DIA/MES/AÑO)', { bold: true, shade: true, span: 2, align: AlignmentType.CENTER }), cell('DESCRIPCION DE LA ACTIVIDAD', { bold: true, shade: true, rows: 2, align: AlignmentType.CENTER }), cell('NOMBRE EMPRESA', { bold: true, shade: true, rows: 2, align: AlignmentType.CENTER }), cell('ORDEN DE COMPRA', { bold: true, shade: true, rows: 2, align: AlignmentType.CENTER }), cell('COSTO', { bold: true, shade: true, rows: 2, align: AlignmentType.CENTER })] }),
    new TableRow({ children: [cell('MANTENIMIENTO PREVENTIVO', { bold: true, shade: true, align: AlignmentType.CENTER, size: 14 }), cell('MANTENIMIENTO CORRECTIVO', { bold: true, shade: true, align: AlignmentType.CENTER, size: 14 })] }),
    ...ms.map(m => new TableRow({ children: [cell(m.tipo !== 'Correctiva' ? fecha(m.fecha) : ''), cell(m.tipo === 'Correctiva' ? fecha(m.fecha) : ''), cell(m.descripcion || ''), cell((m.empresa || '').toUpperCase()), cell(na(m.orden_compra)), cell(m.costo != null ? money(m.costo) : 'NO APLICA')] })),
    ...Array.from({ length: Math.max(0, 6 - ms.length) }, () => new TableRow({ children: Array.from({ length: 6 }, () => cell(' ')) }))
  ];
  const head = logo ? new Paragraph({ alignment: AlignmentType.RIGHT, children: [new ImageRun({ data: logo.data, transformation: { width: Math.round(60 * logo.w / logo.h), height: 60 } })] })
                    : new Paragraph({ alignment: AlignmentType.RIGHT, children: [new TextRun({ ...F, text: DB.cfg('institucion') || 'INACAP', bold: true, size: 26 })] });
  const fH = firma ? Math.round(Math.min(85, 190 * firma.h / firma.w)) : 0;
  const fC = (children, top) => new TableCell({ children, borders: { ...noBorders, ...(top ? { top: B } : {}) }, margins: { top: top ? 40 : 0, bottom: 0, left: 0, right: 0 } });
  const firmaP = [new Table({ width: { size: 3800, type: WidthType.DXA }, columnWidths: [3800], layout: TableLayoutType.FIXED, alignment: AlignmentType.CENTER, borders: { top: NB, bottom: NB, left: NB, right: NB, insideHorizontal: NB, insideVertical: NB }, rows: [
    new TableRow({ children: [fC([new Paragraph({ alignment: AlignmentType.CENTER, spacing: { after: 60 }, children: firma ? [new ImageRun({ data: firma.data, transformation: { width: Math.round(fH * firma.w / firma.h), height: fH } })] : [new TextRun({ ...F, text: ' ', size: 60 })] })])] }),
    new TableRow({ children: [fC([new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ ...F, text: DB.cfg('responsable') || '', bold: true })] })], true)] }),
    new TableRow({ children: [fC([new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ ...F, text: 'Nombre – Firma Colaborador' })] })])] })] })];
  return new Document({ sections: [{ properties: { page: { margin: { top: 1300, bottom: 800, left: 800, right: 800, header: 450 } } }, headers: { default: new Header({ children: [head] }) }, children: [
    tbl([new TableRow({ children: [cell('FICHA DE REGISTRO DE MANTENIMIENTO DE EQUIPO', { bold: true, shade: true, span: 2, align: AlignmentType.CENTER })] }),
      ...[['NOMBRE DEL EQUIPO', (a.nombre || '').toUpperCase()], ['TIPO DE EQUIPO', 'ACTIVO'], ['AREA', DB.cfg('area') || ''], [(DB.cfg('etiqueta_fecha') || 'FECHA SOLICITUD MANTENIMIENTO').toUpperCase(), fecha(e.fecha_llegada)]]
        .map(([k, v]) => new TableRow({ children: [cell(k, { bold: true }), cell(v)] }))], C2),
    gap(),
    tbl([new TableRow({ children: [cell('MARCA', { bold: true }), cell(e.marca || ''), cell('MODELO', { bold: true }), cell(e.modelo || '')] }),
      new TableRow({ children: [cell('UBICACIÓN', { bold: true }), cell(e.lugar || ''), cell('SERIE', { bold: true }), cell(e.serie || '')] })], C4),
    gap(),
    tbl([new TableRow({ children: [cell('CODIGO INVENTARIO', { bold: true }), cell(e.codigo_inventario || ''), cell('CODIGO PROYECTO', { bold: true }), cell(e.codigo_proyecto || '')] }),
      new TableRow({ children: [cell('PERIODO CALIBRACIÓN', { bold: true }), cell(e.calibracion ? (a.frecuencia_calib || 'Anual').toUpperCase() : 'NO APLICA'), cell('', { nob: true }), cell('', { nob: true })] })], C4),
    gap(),
    ...(vigTexto(e) ? [tbl([new TableRow({ children: [cell('MANTENCIÓN DESDE RECEPCIÓN', { bold: true }), cell(vigTexto(e))] })], C2), gap()] : []),
    tbl(hist, C6),
    gap(), gap(),
    ...firmaP
  ] }] });
}
// Exporta fichas Word en ZIP: Área/Sala/Activo/ficha.docx. Un equipo con varias áreas va en cada una.
async function zipFichasArea(area, equipos, boxSel = '#zipProg') {
  const areas = area ? [area] : Object.keys(AREAS);
  const base = (equipos || DB.t.equipos).filter(vivo);
  const pares = [];
  for (const e of base) {
    const suyas = areas.filter(ar => tieneArea(e, ar));
    if (suyas.length) suyas.forEach(ar => pares.push([e, ar]));
    else if (!area) pares.push([e, null]);
  }
  pares.sort((x, y) => rutaFicha(x[0], x[1]).localeCompare(rutaFicha(y[0], y[1]), 'es', { numeric: true }));
  if (!pares.length) return toast('No hay equipos para exportar con ese filtro', 'error');
  const nEq = new Set(pares.map(p => p[0].id)).size;
  const box = $(boxSel);
  box.innerHTML = `<div class="prog" style="margin:12px 0"><div class="prog-bar"><span id="zpb"></span></div><div id="zpt" class="muted" style="margin-top:6px">Preparando…</div></div>`;
  const D = await vendor('js/vendor/docx.umd.js', 'docx'), JSZip = await vendor('js/vendor/jszip.min.js', 'JSZip');
  const firma = await bufDe(DB.cfg('firma')).catch(() => null), logo = await bufLogo();
  const zip = new JSZip(), usados = new Set(), cache = {}, porArea = {};
  for (let i = 0; i < pares.length; i++) {
    const [e, ar] = pares[i]; let ruta = rutaFicha(e, ar);
    if (usados.has(ruta)) ruta = ruta.replace(/\.docx$/, ` (${e.id}).docx`);
    usados.add(ruta);
    cache[e.id] = cache[e.id] || await D.Packer.toBlob(fichaDocx(D, e, firma, logo));
    zip.file(ruta, cache[e.id]);
    porArea[ar || 'Sin área'] = (porArea[ar || 'Sin área'] || 0) + 1;
    if (i % 5 === 0 || i === pares.length - 1) { $('#zpb').style.width = ((i + 1) / pares.length * 100).toFixed(1) + '%'; $('#zpt').textContent = `Ficha ${i + 1} de ${pares.length} · ${(IX.activo[e.activo_id] || {}).nombre || ''}`; await new Promise(r => setTimeout(r)); }
  }
  $('#zpt').textContent = 'Comprimiendo…';
  const blob = await zip.generateAsync({ type: 'blob', compression: 'DEFLATE' }, m => { $('#zpb').style.width = m.percent.toFixed(1) + '%'; });
  const nombre = area ? AREA_CARPETA[area][0].replace(/\s+/g, '_') : 'Todas_las_areas';
  const a = document.createElement('a'); a.href = URL.createObjectURL(blob); a.download = `Fichas_${nombre}_${todayISO()}.zip`; a.click();
  const det = Object.entries(porArea).map(([k, v]) => `${AREAS[k] || k}: ${v}`).join(' · ');
  $('#zpt').textContent = `Listo: ${pares.length} fichas de ${nEq} equipos (${det})${firma ? '' : ' · sin firma: súbela en Configuración'}.`;
}

// =====================================================================
// CALIBRACIONES (equipos etiquetados)
// =====================================================================
async function exportCalibraciones() {
  const rows = eqVivos().filter(e => e.calibracion).map(e => calEquipo(e)).sort((x, y) => (x.diasCal ?? -99999) - (y.diasCal ?? -99999));
  const X = await xlsx(), wb = X.utils.book_new();
  X.utils.book_append_sheet(wb, sheet(X, rows.map(x => ({ 'Código inventario': x.e.codigo_inventario, 'ID': x.e.id, 'Equipo': (IX.activo[x.e.activo_id] || {}).nombre, 'Marca': x.e.marca, 'Modelo': x.e.modelo, 'Serie': x.e.serie, 'Lugar': x.e.lugar,
    'Última calibración': dCell(x.ultCal), 'Próxima calibración': dCell(x.proxCal), 'Días': x.diasCal, 'Estado': EST[x.estadoCal][0] })), [20, 12, 34, 14, 18, 16, 10, 14, 14, 8, 12]), 'Calibraciones');
  X.writeFile(wb, `Calibraciones_${todayISO()}.xlsx`, { cellDates: true });
}
routes.calibraciones = () => {
  const rows = eqVivos().filter(e => e.calibracion).map(e => calEquipo(e)).sort((x, y) => (x.diasCal ?? -99999) - (y.diasCal ?? -99999));
  const hist = DB.t.equipos.filter(e => !e.calibracion && (IX.mByEq[e.id] || []).some(m => m.tipo === 'Calibración')).length;
  view().innerHTML = `<div class="head"><div><h1 class="title">Calibraciones</h1><p class="sub">Equipos etiquetados con fecha de calibración según el instructivo (${rows.length}). ${hist} equipos más tienen calibraciones antiguas en su historial, que se conservan pero no se controlan.</p></div></div>
  <div class="tbl-wrap"><table class="tbl"><thead><tr><th>Código inventario</th><th>Equipo</th><th>Marca / modelo</th><th class="hide-m">Serie</th><th>Lugar</th><th class="c">Última calibración</th><th class="c">Próxima</th><th class="num">Días</th><th>Estado</th></tr></thead><tbody>
  ${rows.map(x => { const e = x.e; return `<tr class="click" data-go="#/equipo/${esc(e.id)}"><td class="mono">${esc(e.codigo_inventario || '—')}</td><td class="nm">${esc((IX.activo[e.activo_id] || {}).nombre || '')}<div class="muted mono">${esc(e.id)}</div></td>
   <td>${esc([e.marca, e.modelo].filter(Boolean).join(' '))}</td><td class="mono hide-m">${esc(e.serie || '')}</td><td>${esc(e.lugar || '—')}</td><td class="c">${fmtD(x.ultCal)}</td><td class="c">${fmtD(x.proxCal)}</td><td class="num">${diasTxt(x.diasCal)}</td><td>${chip(x.estadoCal)}</td></tr>`; }).join('')}
  </tbody></table></div>
  <p class="muted" style="margin-top:10px">Para agregar o quitar un equipo de esta lista: ficha del equipo → Editar → "Requiere calibración".</p>`;
  bindGo(view());
};

// =====================================================================
// AGREGAR EQUIPO (único punto de ingreso: queda en plan, inventario, equipos y ficha)
// =====================================================================
routes.agregar = (pre) => {
  const chkArea = (name, sel) => Object.entries(AREAS).map(([k, v]) => `<label><input type="checkbox" name="${name}" value="${k}" ${(sel || []).includes(k) ? 'checked' : ''}> ${esc(v)}</label>`).join('');
  view().innerHTML = `
  <div class="head"><div><h1 class="title">Agregar equipo</h1><p class="sub">Todo equipo nuevo se ingresa aquí. Queda al tiro en el plan de mantención, el inventario, la lista de equipos y con su ficha lista.</p></div></div>
  <form id="fa" class="grid g2" autocomplete="off">
    <div class="card"><h2>1. Activo del estándar</h2>
      <div class="seg" id="modo" style="margin-bottom:14px"><button type="button" data-m="ex" class="on">Activo existente</button><button type="button" data-m="nu">Activo nuevo</button></div>
      <div id="bEx" class="form" style="grid-template-columns:1fr">
        <label>Activo<input id="buscA" list="actList" placeholder="Escribe el nombre, código o ID del activo"><datalist id="actList">${DB.t.activos.map(a => `<option value="${esc(a.id + ' · ' + a.nombre)}">`).join('')}</datalist></label>
        <div id="infoA" class="muted"></div>
      </div>
      <div id="bNu" class="form" style="display:none">
        <label class="full">Nombre del activo<input name="a_nombre"></label>
        <label class="full">Especificación técnica<textarea name="a_especificacion" style="min-height:70px"></textarea></label>
        <label>Código PeopleSoft<input name="a_codigo_peoplesoft" placeholder="Vacío = SC/PD"></label>
        <label>Frecuencia de mantención<select name="a_frecuencia">${opts(['Anual', 'Semestral', 'Mensual'], 'Anual')}</select></label>
        <label>Prioridad<select name="a_prioridad">${opts(['A', 'B', 'C'], 'C')}</select></label>
        <label>Instructivo<input name="a_instructivo" value="No incluido en instructivo" list="instrList"><datalist id="instrList">${opts(['Area Energía', 'Area Automatización y Robótica', 'Area Mecánica (Mecatrónica)', 'No incluido en instructivo'])}</datalist></label>
        <label>Cantidad estándar<input type="number" name="a_cantidad_estandar"></label>
        <label>Cantidad necesaria<input type="number" name="a_cantidad_necesaria"></label>
        <label>Valor unitario (UF c/IVA)<input type="number" step="0.01" name="a_valor_unitario_uf"></label>
        <label>Frecuencia de calibración<select name="a_frecuencia_calib">${opts(['Anual', 'Semestral', 'Bienal'], 'Anual')}</select></label>
        <label class="full">Asignaturas<textarea name="a_asignaturas" style="min-height:50px"></textarea></label>
      </div>
    </div>
    <div class="card"><h2>2. Datos del equipo</h2>
      <div class="form">
        <label>Marca<input name="marca"></label>
        <label>Modelo<input name="modelo"></label>
        <label>Cantidad de equipos<input type="number" name="cant" value="1" min="1" max="50"></label>
        <label id="lSerie">N° de serie<input name="serie"></label>
        <label class="full" id="lSeries" style="display:none">N° de serie (uno por línea, en orden; puede quedar vacío)<textarea name="series" style="min-height:70px"></textarea></label>
        <label>Código inventario (PeopleSoft u otro)<input name="codigo_inventario"></label>
        <label>Código proyecto<input name="codigo_proyecto"></label>
        <label>${esc(DB.cfg('etiqueta_fecha') || 'Fecha de llegada')}<input type="date" name="fecha_llegada" value="${todayISO()}"></label>
        <label>Lugar<select name="lugar">${lugarOpts('')}</select></label>
        <label>Estado<select name="estado">${opts(['Bueno', 'Reparable', 'Malo'], 'Bueno')}</select></label>
        <div class="full" style="grid-column:1/-1"><label style="margin-bottom:4px">Áreas de entrega</label><div class="checks" id="areasBox">${chkArea('area')}</div></div>
        <div class="full checks" style="grid-column:1/-1"><label><input type="checkbox" name="calibracion"> Requiere calibración (equipo etiquetado con fecha de calibración)</label></div>
        <label class="full">Observaciones<textarea name="observaciones" style="min-height:50px"></textarea></label>
        <div class="full checks" style="grid-column:1/-1"><label><input type="checkbox" name="_ini" checked> Registrar revisión de recepción con la fecha de llegada (entra al plan al día)</label></div>
      </div>
      <div class="form-actions"><button type="button" class="btn" id="limpiar">Limpiar</button><button type="button" class="btn primary" id="guardar">Agregar equipo</button></div>
    </div>
  </form>
  <div id="res"></div>`;
  let modo = 'ex', act = null;
  const f = $('#fa'), val = n => (f.elements[n].value || '').trim() || null;
  $$('#modo button').forEach(b => b.onclick = () => { modo = b.dataset.m; $$('#modo button').forEach(x => x.classList.toggle('on', x === b)); $('#bEx').style.display = modo === 'ex' ? '' : 'none'; $('#bNu').style.display = modo === 'nu' ? '' : 'none'; });
  const elegir = () => {
    const id = ($('#buscA').value.match(/^A-\d+/) || [])[0]; act = id && IX.activo[id] ? IX.activo[id] : null;
    if (!act) { $('#infoA').textContent = ''; return; }
    const eqs = IX.eqBy[act.id] || [];
    $('#infoA').innerHTML = `${eqs.length} equipos actuales · ${esc(lugarNombre(act.lugar))} · ${esc(act.frecuencia || '')}<br>Código PeopleSoft: ${esc(act.codigo_peoplesoft || 'SC/PD')} ${areaTags(act.areas)}`;
    f.elements.lugar.value = act.lugar || '';
    $$('[name=area]', f).forEach(c => c.checked = (act.areas || []).includes(c.value));
    if (!f.elements.codigo_inventario.value && act.codigo_peoplesoft && !sinCod(act.codigo_peoplesoft)) f.elements.codigo_inventario.value = act.codigo_peoplesoft;
  };
  $('#buscA').oninput = elegir;
  if (pre && IX.activo[pre]) { $('#buscA').value = pre + ' · ' + IX.activo[pre].nombre; elegir(); }
  f.elements.cant.oninput = () => { const many = (parseInt(f.elements.cant.value) || 1) > 1; $('#lSerie').style.display = many ? 'none' : ''; $('#lSeries').style.display = many ? '' : 'none'; };
  $('#limpiar').onclick = () => routes.agregar();
  $('#guardar').onclick = () => guard(async () => {
    const areas = $$('[name=area]:checked', f).map(c => c.value);
    const cant = Math.min(50, Math.max(1, parseInt(f.elements.cant.value) || 1));
    if (modo === 'ex' && !act) return toast('Elige el activo de la lista (o cambia a "Activo nuevo")', 'error');
    if (modo === 'nu' && !val('a_nombre')) return toast('Escribe el nombre del activo nuevo', 'error');
    if (!areas.length && !confirm('No marcaste ninguna área de entrega. ¿Agregar igual?')) return;
    const lugar = val('lugar');
    const box = $('#res'); box.innerHTML = `<div class="card" style="margin-top:16px"><div class="prog-bar"><span id="agb" style="width:5%"></span></div><div id="agt" class="muted" style="margin-top:6px">Guardando…</div></div>`;
    const paso = (pct, t) => { $('#agb').style.width = pct + '%'; $('#agt').textContent = t; };
    let a = act;
    if (modo === 'nu') {
      const n = Math.max(0, ...DB.t.activos.map(x => parseInt(String(x.id).replace(/\D/g, '')) || 0)) + 1;
      a = { id: 'A-' + String(n).padStart(3, '0'), nombre: val('a_nombre'), especificacion: val('a_especificacion'), codigo_peoplesoft: val('a_codigo_peoplesoft') || 'S/C PD', lugar,
        frecuencia: val('a_frecuencia'), prioridad: val('a_prioridad'), instructivo: val('a_instructivo'), frecuencia_calib: val('a_frecuencia_calib'), asignaturas: val('a_asignaturas'),
        calibracion: false, sin_recepcion: false, carrera_ar: areas.includes('AER'), carrera_en: areas.includes('EN'), carrera_me: areas.includes('ME'), areas,
        cantidad_estandar: f.elements.a_cantidad_estandar.value === '' ? null : +f.elements.a_cantidad_estandar.value,
        cantidad_necesaria: f.elements.a_cantidad_necesaria.value === '' ? null : +f.elements.a_cantidad_necesaria.value,
        valor_unitario_uf: f.elements.a_valor_unitario_uf.value === '' ? null : +f.elements.a_valor_unitario_uf.value };
      paso(15, 'Creando activo ' + a.id + '…');
      await DB.insert('activos', a); reindex();
    }
    const series = cant > 1 ? (f.elements.series.value || '').split('\n').map(x => x.trim()) : [val('serie')];
    const base = Math.max(0, ...(IX.eqAllBy[a.id] || []).map(x => parseInt(String(x.id).split('-').pop()) || 0));
    const nuevos = Array.from({ length: cant }, (_, i) => ({ id: `${a.id}-${String(base + i + 1).padStart(2, '0')}`, activo_id: a.id, marca: val('marca'), modelo: val('modelo'), serie: series[i] || null,
      codigo_inventario: val('codigo_inventario'), codigo_proyecto: val('codigo_proyecto'), fecha_llegada: val('fecha_llegada'), lugar, estado: val('estado') || 'Bueno',
      calibracion: f.elements.calibracion.checked, areas, observaciones: val('observaciones') }));
    paso(45, `Creando ${cant} equipo(s)…`);
    await DB.insert('equipos', nuevos);
    if (f.elements._ini.checked) {
      paso(70, 'Registrando revisión de recepción…');
      await DB.insert('mantenciones', nuevos.map(e => ({ activo_id: a.id, equipo_id: e.id, fecha: e.fecha_llegada || todayISO(), tipo: 'Preventiva',
        descripcion: 'Revisión de recepción del equipo (ingreso al inventario).\n' + (DB.cfg('checklist') || ''), realizada_por: DB.cfg('responsable') || null, empresa: 'INTERNO' })));
    }
    paso(90, 'Actualizando plan e inventario…');
    reindex(); await recalcAreasActivo(a.id); reindex();
    paso(100, 'Listo');
    box.innerHTML = `<div class="card" style="margin-top:16px;border-left:4px solid var(--ok,#2e7d32)"><h2>✓ ${cant === 1 ? 'Equipo agregado' : cant + ' equipos agregados'} a ${esc(a.id)} · ${esc(a.nombre)}</h2>
      <p class="muted">Ya aparece${cant === 1 ? '' : 'n'} en el plan de mantención, el inventario (${esc(lugarNombre(lugar))}) y en Equipos. Ahora el activo tiene ${(IX.eqBy[a.id] || []).length} equipos.</p>
      <div class="toolbar">${nuevos.map(e => `<a class="btn sm" href="#/equipo/${esc(e.id)}">Ver ${esc(e.id)}</a><a class="btn sm" href="#/imprimir/equipo/${esc(e.id)}">Ficha ${esc(e.id)}</a>`).join('')}
      <a class="btn sm" href="#/activo/${esc(a.id)}">Ver activo</a><button class="btn sm primary" id="otro">Agregar otro</button></div></div>`;
    $('#otro').onclick = () => routes.agregar(a.id);
    toast(cant === 1 ? 'Equipo agregado en todos lados' : `${cant} equipos agregados en todos lados`);
  });
};

// =====================================================================
// TRASLADOS
// =====================================================================
const MOTIVOS = ['Uso en clases', 'Reubicación', 'Préstamo a otra área', 'Mantención o reparación', 'Calibración externa', 'Servicio técnico externo', 'Baja'];
const nuevoLote = () => 'T' + new Date().toISOString().slice(2, 10).replace(/-/g, '') + '-' + Math.random().toString(36).slice(2, 6).toUpperCase();
function pendienteRetorno(t) {
  if (t.tipo !== 'Temporal') return false;
  return !(DB.t.traslados || []).some(x => x.tipo === 'Retorno' && x.equipo_id === t.equipo_id && (x.fecha > t.fecha || (x.fecha === t.fecha && x.id > t.id)));
}
function trasTable(list, showEq) {
  if (!list.length) return '<div class="empty">Sin traslados registrados</div>';
  list = [...list].sort((a, b) => b.fecha.localeCompare(a.fecha) || (b.id - a.id));
  return `<div class="tbl-wrap"><table class="tbl"><thead><tr><th class="c">Fecha</th>${showEq ? '<th>Equipo</th>' : ''}<th>Desde</th><th>Hacia</th><th>Tipo</th><th class="hide-m">Motivo</th><th class="hide-m">Entregó / recibió</th><th></th></tr></thead><tbody>
  ${list.map(t => { const e = IX.equipo[t.equipo_id] || {}; const pend = pendienteRetorno(t);
    return `<tr><td class="c">${fmtD(t.fecha)}</td>
    ${showEq ? `<td><a href="#/equipo/${esc(t.equipo_id)}" class="mono">${esc(t.equipo_id)}</a><div class="spec">${esc((IX.activo[t.activo_id] || {}).nombre || '')}${e.serie ? ' · S/N ' + esc(e.serie) : ''}</div></td>` : ''}
    <td>${esc(t.desde || '—')}</td><td><b>${esc(t.hacia)}</b></td>
    <td><span class="tag ${t.tipo === 'Temporal' ? 'cal' : ''}">${esc(t.tipo)}</span>${pend ? `<div class="muted" style="font-size:11.5px">Vuelve ${fmtD(t.fecha_retorno)}</div>` : ''}</td>
    <td class="hide-m">${esc(t.motivo || '')}</td><td class="hide-m">${esc(t.entregado_por || '—')} / ${esc(t.recibido_por || '—')}</td>
    <td style="white-space:nowrap">${pend ? `<button class="btn sm" data-ret="${t.id}">Registrar retorno</button> ` : ''}<a class="btn sm" href="#/imprimir/acta/${esc(t.lote)}">Acta</a> <button class="btn sm" data-edtr="${t.id}">Editar</button></td></tr>`; }).join('')}
  </tbody></table></div>`;
}
function bindTras(root) {
  $$('[data-ret]', root).forEach(b => b.onclick = () => {
    const t = DB.t.traslados.find(x => String(x.id) === b.dataset.ret);
    trasladoForm({ activoId: t.activo_id, equipoIds: [t.equipo_id], retornoDe: t });
  });
  $$('[data-edtr]', root).forEach(b => b.onclick = () => editarTraslado(DB.t.traslados.find(x => String(x.id) === b.dataset.edtr)));
}
function trasladoForm({ activoId, equipoIds, retornoDe }) {
  const eqs = activoId ? (IX.eqBy[activoId] || []) : [];
  const sel = new Set(equipoIds || eqs.map(e => e.id));
  const one = equipoIds && equipoIds.length === 1;
  const hacia0 = retornoDe ? (retornoDe.desde || '') : '';
  openModal(`<h2>${retornoDe ? 'Registrar retorno' : 'Registrar traslado'}</h2>
  <p class="muted" style="margin-top:-8px">${esc((IX.activo[activoId] || {}).nombre || '')}${one ? ' · ' + esc(equipoIds[0]) + ' · hoy en ' + esc((IX.equipo[equipoIds[0]] || {}).lugar || '—') : ''}</p>
  <form class="form" id="f">
    <label>Fecha<input type="date" name="fecha" required value="${todayISO()}"></label>
    <label>Hacia (lugar de destino)<input name="hacia" list="lugList" required value="${esc(hacia0)}" placeholder="Ej: LEE, TIC, PAÑOL"><datalist id="lugList">${lugaresOrden().map(l => `<option value="${esc(l.codigo)}">${esc(l.nombre || '')}</option>`).join('')}</datalist></label>
    ${retornoDe ? '<input type="hidden" name="tipo" value="Retorno">' : `<label>Tipo<select name="tipo">${opts([['Permanente', 'Permanente (queda en el destino)'], ['Temporal', 'Temporal (vuelve después)']], 'Permanente')}</select></label>
    <label id="retBox" style="display:none">Fecha estimada de retorno<input type="date" name="fecha_retorno"></label>`}
    <label class="full">Motivo<input name="motivo" list="motList" value="${retornoDe ? 'Retorno de traslado temporal' : ''}"><datalist id="motList">${opts(MOTIVOS)}</datalist></label>
    <label>Solicitado por<input name="solicitado_por" placeholder="Docente o área que lo pide"></label>
    <label>Entregado por<input name="entregado_por" value="${esc(DB.cfg('responsable') || '')}"></label>
    <label>Recibido por<input name="recibido_por"></label>
    <label class="full">Observaciones<textarea name="observaciones" style="min-height:50px"></textarea></label>
    ${!one && eqs.length ? `<div class="full"><label style="margin-bottom:6px">Equipos a trasladar</label><div class="eqlist">
      <label><input type="checkbox" id="chkAll" ${sel.size === eqs.length ? 'checked' : ''}> <b>Todos (${eqs.length})</b></label>
      ${eqs.map(e => `<label><input type="checkbox" name="eq" value="${esc(e.id)}" ${sel.has(e.id) ? 'checked' : ''}> <span class="mono">${esc(e.id)}</span> ${esc([e.marca, e.modelo, e.serie && 'S/N ' + e.serie].filter(Boolean).join(' · '))} <span class="muted">· en ${esc(e.lugar || '—')}</span></label>`).join('')}</div></div>` : ''}
  </form>
  <div class="form-actions"><button class="btn" data-close>Cancelar</button><button class="btn primary" id="ok">Guardar y generar acta</button></div>`, card => {
    const tipo = $('[name=tipo]', card);
    if (tipo && tipo.tagName === 'SELECT') tipo.onchange = () => { $('#retBox', card).style.display = tipo.value === 'Temporal' ? '' : 'none'; };
    const ca = $('#chkAll', card); if (ca) ca.onchange = () => $$('[name=eq]', card).forEach(x => x.checked = ca.checked);
    $('#ok', card).onclick = () => guard(async () => {
      const f = $('#f', card); if (!f.reportValidity()) return;
      const fd = new FormData(f);
      const ids = one ? equipoIds : $$('[name=eq]:checked', card).map(x => x.value);
      if (!ids.length) return toast('Selecciona al menos un equipo', 'error');
      const hacia = fd.get('hacia').trim().toUpperCase();
      if (!DB.t.lugares.some(l => l.codigo === hacia)) {
        if (!confirm(`"${hacia}" no está en la lista de lugares. ¿Agregarlo como lugar nuevo?`)) return;
        await DB.insert('lugares', { codigo: hacia, nombre: null, orden: 100 });
      }
      const lote = nuevoLote(), v = k => (fd.get(k) || '').trim() || null;
      const rows = ids.map(id => ({ lote, equipo_id: id, activo_id: IX.equipo[id].activo_id, fecha: fd.get('fecha'), desde: IX.equipo[id].lugar || null, hacia,
        tipo: fd.get('tipo') || 'Permanente', fecha_retorno: fd.get('tipo') === 'Temporal' ? v('fecha_retorno') : null,
        motivo: v('motivo'), solicitado_por: v('solicitado_por'), entregado_por: v('entregado_por'), recibido_por: v('recibido_por'), observaciones: v('observaciones') }));
      $('#ok', card).disabled = true;
      await DB.insert('traslados', rows);
      for (const id of ids) await DB.update('equipos', id, { lugar: hacia });
      closeModal(); reindex();
      toast(ids.length > 1 ? `${ids.length} equipos trasladados a ${hacia}` : `Equipo trasladado a ${hacia}`);
      go('#/imprimir/acta/' + lote);
    });
  });
}
function editarTraslado(t) {
  const hermanos = DB.t.traslados.filter(x => x.lote === t.lote);
  openModal(`<h2>Editar traslado ${esc(t.lote)}</h2><p class="muted" style="margin-top:-8px">Los cambios se aplican a los ${hermanos.length} equipo(s) de esta acta. El lugar de destino no se edita: si fue un error, registra un nuevo traslado.</p>
  <form class="form" id="f">
    <label>Fecha<input type="date" name="fecha" value="${esc(t.fecha)}"></label>
    <label>Motivo<input name="motivo" list="motList" value="${esc(t.motivo || '')}"><datalist id="motList">${opts(MOTIVOS)}</datalist></label>
    <label>Solicitado por<input name="solicitado_por" value="${esc(t.solicitado_por || '')}"></label>
    <label>Entregado por<input name="entregado_por" value="${esc(t.entregado_por || '')}"></label>
    <label>Recibido por<input name="recibido_por" value="${esc(t.recibido_por || '')}"></label>
    ${t.tipo === 'Temporal' ? `<label>Fecha estimada de retorno<input type="date" name="fecha_retorno" value="${esc(t.fecha_retorno || '')}"></label>` : '<span></span>'}
    <label class="full">Observaciones<textarea name="observaciones" style="min-height:50px">${esc(t.observaciones || '')}</textarea></label>
  </form>
  <div class="form-actions"><button class="btn danger" id="del" style="margin-right:auto">Eliminar registro</button><button class="btn" data-close>Cancelar</button><button class="btn primary" id="ok">Guardar</button></div>`, card => {
    $('#ok', card).onclick = () => guard(async () => {
      const fd = new FormData($('#f', card)), patch = {};
      for (const [k, v] of fd.entries()) patch[k] = v.trim() || null;
      for (const h of hermanos) await DB.update('traslados', h.id, patch);
      closeModal(); reindex(); toast('Traslado actualizado'); render();
    });
    $('#del', card).onclick = () => guard(async () => {
      if (!confirm('¿Eliminar este registro de traslado (todos los equipos de la misma acta)? El lugar actual de los equipos no cambia. No se puede deshacer.')) return;
      for (const h of hermanos) await DB.remove('traslados', h.id);
      closeModal(); reindex(); toast('Registro eliminado'); render();
    });
  });
}
// =====================================================================
// BAJAS DE EQUIPOS (con historial y acta)
// =====================================================================
const MOTIVOS_BAJA = ['Daño irreparable', 'Obsolescencia', 'Fin de vida útil', 'Pérdida o robo', 'Traspaso a otra sede', 'Reparación no conveniente (costo)', 'Otro'];
const bjSt = { q: '', motivo: '', anio: '', ver: 'vigentes' };
const nuevoLoteBaja = () => 'B' + new Date().toISOString().slice(2, 10).replace(/-/g, '') + '-' + Math.random().toString(36).slice(2, 6).toUpperCase();
routes.bajas = (pre) => {
  if (DB.faltaBajas) { view().innerHTML = `<h1 class="title">Dar de baja</h1><div class="card"><b>Falta crear la tabla de bajas en la base de datos.</b><p class="muted">Pídele a Claude que la cree (es un paso único) y recarga la página.</p></div>`; return; }
  const lista = [];
  view().innerHTML = `
  <div class="head"><div><h1 class="title">Dar de baja</h1><p class="sub">El equipo sale del plan, el inventario y las exportaciones, pero su ficha, fotos e historial se conservan. Cada baja queda registrada con su acta.</p></div></div>
  <div class="grid g2">
    <div class="card"><h2>1. Equipos a dar de baja</h2>
      <div class="form" style="grid-template-columns:1fr auto;align-items:end">
        <label>Buscar equipo<input id="bq" list="bqList" placeholder="ID, serie, código o nombre"><datalist id="bqList">${eqVivos().map(e => `<option value="${esc(e.id + ' · ' + ((IX.activo[e.activo_id] || {}).nombre || '') + (e.serie ? ' · S/N ' + e.serie : '') + (e.codigo_inventario ? ' · ' + e.codigo_inventario : ''))}">`).join('')}</datalist></label>
        <button type="button" class="btn" id="bAdd">Agregar</button></div>
      <div id="bList" style="margin-top:12px"></div></div>
    <div class="card"><h2>2. Datos de la baja</h2>
      <form class="form" id="bf">
        <label>Fecha de baja<input type="date" name="fecha" value="${todayISO()}" required></label>
        <label>Motivo<select name="motivo">${opts(MOTIVOS_BAJA, 'Daño irreparable')}</select></label>
        <label class="full">Detalle / diagnóstico<textarea name="detalle" style="min-height:70px" placeholder="Qué le pasó al equipo, evaluación técnica, etc."></textarea></label>
        <label>N° documento / resolución / memo<input name="documento"></label>
        <label>Autorizado por<input name="autorizado_por" placeholder="Ej: Director de área"></label>
        <label>Responsable<input name="responsable" value="${esc(DB.cfg('responsable') || '')}"></label>
        <label>Respaldo (foto, informe, PDF)<input type="file" name="archivo" accept=".pdf,image/*"></label>
      </form>
      <div class="form-actions"><button type="button" class="btn danger" id="bOk">Dar de baja</button></div>
      <div id="bRes"></div></div>
  </div>
  <div class="card" style="margin-top:16px"><div class="head" style="margin-bottom:8px"><h2 style="margin:0">Historial de bajas</h2></div>
    <div class="toolbar"><input type="search" id="hq" placeholder="Equipo, serie, código, motivo o documento" value="${esc(bjSt.q)}">
      <select id="hm">${opts(MOTIVOS_BAJA, bjSt.motivo, 'Todos los motivos')}</select>
      <select id="ha">${opts([...new Set((DB.t.bajas || []).map(b => b.fecha.slice(0, 4)))].sort().reverse(), bjSt.anio, 'Todos los años')}</select>
      <select id="hv">${opts([['vigentes', 'Vigentes'], ['revertidas', 'Revertidas'], ['todas', 'Todas']], bjSt.ver)}</select></div>
    <div id="hTbl"></div></div>`;
  const drawList = () => {
    $('#bList').innerHTML = lista.length ? `<table class="tbl"><thead><tr><th>ID</th><th>Equipo</th><th>Serie</th><th>Lugar</th><th></th></tr></thead><tbody>${lista.map((e, i) => `<tr><td class="mono">${esc(e.id)}</td><td class="nm">${esc((IX.activo[e.activo_id] || {}).nombre || '')}<div class="muted">${esc([e.marca, e.modelo].filter(Boolean).join(' '))}</div></td><td class="mono">${esc(e.serie || '—')}</td><td>${esc(e.lugar || '—')}</td><td><button class="btn sm" data-q="${i}">Quitar</button></td></tr>`).join('')}</tbody></table>`
      : '<div class="empty">Busca y agrega uno o más equipos</div>';
    $$('[data-q]', $('#bList')).forEach(b => b.onclick = () => { lista.splice(+b.dataset.q, 1); drawList(); });
    $('#bOk').textContent = lista.length > 1 ? `Dar de baja (${lista.length} equipos)` : 'Dar de baja';
  };
  const add = id => { const e = IX.equipo[id]; if (!e || !vivo(e)) return toast('Elige un equipo en uso de la lista', 'error'); if (!lista.includes(e)) lista.push(e); $('#bq').value = ''; drawList(); };
  $('#bAdd').onclick = () => add(($('#bq').value.match(/^A-\d+-\d+/) || [])[0]);
  $('#bq').onkeydown = ev => { if (ev.key === 'Enter') { ev.preventDefault(); $('#bAdd').click(); } };
  if (pre) add(pre); else drawList();
  $('#bOk').onclick = () => guard(async () => {
    if (!lista.length) return toast('Agrega al menos un equipo', 'error');
    const f = $('#bf'); if (!f.reportValidity()) return;
    const fd = new FormData(f), v = k => (fd.get(k) || '').trim() || null;
    if (fd.get('motivo') === 'Otro' && !v('detalle')) return toast('Si el motivo es "Otro", explica en el detalle', 'error');
    if (!confirm(`¿Dar de baja ${lista.length === 1 ? 'el equipo ' + lista[0].id : lista.length + ' equipos'}? Saldrá${lista.length > 1 ? 'n' : ''} del plan y del inventario (queda en el historial y se puede revertir).`)) return;
    const box = $('#bRes'); box.innerHTML = `<div class="prog-bar" style="margin-top:12px"><span id="bpb" style="width:5%"></span></div><div id="bpt" class="muted" style="margin-top:6px">Guardando…</div>`;
    const paso = (p, t) => { $('#bpb').style.width = p + '%'; $('#bpt').textContent = t; };
    const lote = nuevoLoteBaja();
    let archivo = null; const file = fd.get('archivo');
    if (file && file.size) { paso(15, 'Subiendo respaldo…'); archivo = await DB.uploadFile(file, 'bajas'); }
    paso(35, 'Registrando bajas…');
    await DB.insert('bajas', lista.map(e => ({ lote, equipo_id: e.id, activo_id: e.activo_id, fecha: v('fecha'), motivo: fd.get('motivo'), detalle: v('detalle'), documento: v('documento'),
      autorizado_por: v('autorizado_por'), responsable: v('responsable'), archivo_path: archivo,
      datos: { activo: (IX.activo[e.activo_id] || {}).nombre, marca: e.marca, modelo: e.modelo, serie: e.serie, codigo_inventario: e.codigo_inventario, lugar: e.lugar, estado_anterior: e.estado, areas: e.areas || [] } })));
    for (let i = 0; i < lista.length; i++) { paso(40 + 50 * (i + 1) / lista.length, `Actualizando equipo ${i + 1} de ${lista.length}…`); await DB.update('equipos', lista[i].id, { estado: 'Dado de baja' }); }
    reindex(); for (const aid of new Set(lista.map(e => e.activo_id))) await recalcAreasActivo(aid); reindex();
    paso(100, 'Listo');
    toast(lista.length === 1 ? 'Equipo dado de baja' : `${lista.length} equipos dados de baja`);
    go('#/imprimir/baja/' + lote);
  });
  const drawHist = () => {
    const q = norm(bjSt.q);
    const rows = [...(DB.t.bajas || [])].filter(b => (bjSt.ver === 'todas' || (bjSt.ver === 'revertidas') === !!b.revertida) && (!bjSt.motivo || b.motivo === bjSt.motivo) && (!bjSt.anio || b.fecha.startsWith(bjSt.anio))
      && (!q || norm(`${b.equipo_id} ${b.lote} ${b.motivo} ${b.documento} ${b.detalle} ${JSON.stringify(b.datos || {})}`).includes(q))).sort((x, y) => y.fecha.localeCompare(x.fecha) || y.id - x.id);
    $('#hTbl').innerHTML = `<div class="tbl-wrap"><table class="tbl"><thead><tr><th class="c">Fecha</th><th>ID</th><th>Equipo</th><th class="hide-m">Marca / modelo · serie</th><th class="hide-m">Código</th><th>Motivo</th><th class="hide-m">Documento</th><th></th></tr></thead><tbody>
      ${rows.map(b => { const d = b.datos || {}; return `<tr><td class="c">${fmtD(b.fecha)}</td><td class="mono">${b.equipo_id ? `<a href="#/equipo/${esc(b.equipo_id)}">${esc(b.equipo_id)}</a>` : '—'}</td><td class="nm">${esc(d.activo || (IX.activo[b.activo_id] || {}).nombre || '')}${b.revertida ? ` <span class="tag">Revertida ${fmtD(b.fecha_reversion)}</span>` : ''}</td>
        <td class="hide-m">${esc([d.marca, d.modelo].filter(Boolean).join(' ') || '—')}${d.serie ? '<div class="muted mono">S/N ' + esc(d.serie) + '</div>' : ''}</td><td class="mono hide-m">${esc(d.codigo_inventario || '')}</td><td>${esc(b.motivo)}${b.detalle ? `<div class="muted" style="font-size:12px">${esc(b.detalle.slice(0, 80))}</div>` : ''}</td><td class="hide-m">${esc(b.documento || '')}</td>
        <td style="white-space:nowrap"><a class="btn sm" href="#/imprimir/baja/${esc(b.lote)}">Acta</a>${b.archivo_path ? ` <button class="btn sm" data-arch="${esc(b.archivo_path)}">Respaldo</button>` : ''}${!b.revertida && b.equipo_id && IX.equipo[b.equipo_id] && !vivo(IX.equipo[b.equipo_id]) ? ` <button class="btn sm" data-rev="${esc(b.equipo_id)}">Revertir</button>` : ''}</td></tr>`; }).join('')}
      </tbody></table>${rows.length ? '' : '<div class="empty">Sin bajas registradas</div>'}</div><div class="count">${rows.length} registro(s)</div>`;
    $$('[data-rev]', $('#hTbl')).forEach(b => b.onclick = () => revertirBaja(IX.equipo[b.dataset.rev]));
    $$('[data-arch]', $('#hTbl')).forEach(b => b.onclick = () => guard(async () => { const u = await DB.fileUrl(b.dataset.arch); u ? window.open(u, '_blank') : toast('No se encontró el archivo', 'error'); }));
  };
  const bind = (id, k) => $(id).oninput = ev => { bjSt[k] = ev.target.value; drawHist(); };
  bind('#hq', 'q'); bind('#hm', 'motivo'); bind('#ha', 'anio'); bind('#hv', 'ver');
  drawHist();
};
function revertirBaja(e) {
  const b = IX.bajaDe[e.id];
  openModal(`<h2>Revertir baja de ${esc(e.id)}</h2><p class="muted">El equipo vuelve a estar en uso: aparece otra vez en el plan, el inventario y las exportaciones. La baja queda en el historial marcada como "revertida".</p>
  <form class="form" id="rf"><label>Fecha<input type="date" name="fecha" value="${todayISO()}"></label><label>Estado al reactivar<select name="estado">${opts(['Bueno', 'Reparable', 'Malo'], (b && b.datos && b.datos.estado_anterior && b.datos.estado_anterior !== 'Dado de baja') ? b.datos.estado_anterior : 'Bueno')}</select></label>
  <label class="full">Motivo de la reversión<textarea name="motivo" style="min-height:60px" placeholder="Ej: se dio de baja por error, se logró reparar…"></textarea></label></form>
  <div class="form-actions"><button class="btn" data-close>Cancelar</button><button class="btn primary" id="ok">Revertir baja</button></div>`, card => {
    $('#ok', card).onclick = () => guard(async () => {
      const fd = new FormData($('#rf', card));
      if (!(fd.get('motivo') || '').trim()) return toast('Indica el motivo de la reversión', 'error');
      await DB.update('equipos', e.id, { estado: fd.get('estado') });
      if (b) await DB.update('bajas', b.id, { revertida: true, fecha_reversion: fd.get('fecha') || todayISO(), motivo_reversion: fd.get('motivo').trim() });
      reindex(); await recalcAreasActivo(e.activo_id); reindex(); closeModal(); toast('Baja revertida: el equipo vuelve a estar en uso'); render();
    });
  });
}
async function actaBaja(lote) {
  const rows = (DB.t.bajas || []).filter(b => b.lote === lote).sort((a, b) => String(a.equipo_id).localeCompare(String(b.equipo_id), 'es', { numeric: true }));
  if (!rows.length) { view().innerHTML = '<div class="empty">Acta no encontrada</div>'; return; }
  const b = rows[0];
  const firma = await DB.fileUrl(DB.cfg('firma')), logo = await logoUrl();
  const firmaResp = firma && b.responsable && norm(b.responsable) === norm(DB.cfg('responsable'));
  view().innerHTML = `<div class="print-tools no-print"><a class="btn" href="#/bajas">← Volver</a><button class="btn primary" onclick="window.print()">Imprimir / Guardar PDF</button><span class="muted">Acta ${esc(lote)} · ${rows.length} equipo(s)${rows.some(r => r.revertida) ? ' · contiene bajas revertidas' : ''}</span></div>
  <div class="ficha acta">
    <div class="fhead">${logo ? `<img src="${logo}" alt="">` : `<span class="inst">${esc(DB.cfg('institucion') || 'INACAP')}</span>`}</div>
    <table><tr><td class="ttl" colspan="4">ACTA DE BAJA DE EQUIPOS</td></tr>
      <tr><td class="k">N° ACTA</td><td>${esc(lote)}</td><td class="k">FECHA</td><td>${fmtD(b.fecha).replace(/-/g, '/')}</td></tr>
      <tr><td class="k">ÁREA</td><td>${esc(DB.cfg('area') || '')}</td><td class="k">SEDE</td><td>${esc(DB.cfg('sede') || '')}</td></tr>
      <tr><td class="k">MOTIVO</td><td>${esc(b.motivo.toUpperCase())}</td><td class="k">DOCUMENTO</td><td>${esc(b.documento || '')}</td></tr>
      ${b.detalle ? `<tr><td class="k">DETALLE</td><td colspan="3">${esc(b.detalle).replace(/\n/g, '<br>')}</td></tr>` : ''}</table>
    <table class="hist"><thead><tr><th>N°</th><th>ID</th><th>EQUIPO</th><th>MARCA / MODELO</th><th>SERIE</th><th>CÓDIGO INVENTARIO</th><th>LUGAR</th><th>ESTADO ANTERIOR</th></tr></thead><tbody>
    ${rows.map((r, i) => { const d = r.datos || {}; return `<tr><td>${i + 1}</td><td>${esc(r.equipo_id || '')}</td><td>${esc(d.activo || '')}${r.revertida ? ' (revertida)' : ''}</td><td>${esc([d.marca, d.modelo].filter(Boolean).join(' / '))}</td><td>${esc(d.serie || '')}</td><td>${esc(d.codigo_inventario || '')}</td><td>${esc(d.lugar || '')}</td><td>${esc(d.estado_anterior || '')}</td></tr>`; }).join('')}
    </tbody></table>
    <div class="firmas">
      <div class="firma">${firmaResp ? `<img src="${firma}" alt="Firma">` : '<div style="height:18mm"></div>'}<div class="line">${esc(b.responsable || '')}</div><div>Responsable</div></div>
      <div class="firma"><div style="height:18mm"></div><div class="line">${esc(b.autorizado_por || '')}</div><div>Autorizado por</div></div>
    </div>
  </div>`;
}
async function exportBajas() {
  const X = await xlsx(), wb = X.utils.book_new();
  const rows = [...(DB.t.bajas || [])].sort((a, b) => b.fecha.localeCompare(a.fecha)).map(b => { const d = b.datos || {}; return {
    'Acta': b.lote, 'Fecha baja': dCell(b.fecha), 'ID equipo': b.equipo_id, 'Activo': d.activo, 'Marca': d.marca, 'Modelo': d.modelo, 'Serie': d.serie, 'Código inventario': d.codigo_inventario,
    'Lugar': d.lugar, 'Estado anterior': d.estado_anterior, 'Motivo': b.motivo, 'Detalle': b.detalle, 'Documento': b.documento, 'Autorizado por': b.autorizado_por, 'Responsable': b.responsable,
    'Revertida': b.revertida ? 'Sí' : '', 'Fecha reversión': dCell(b.fecha_reversion), 'Motivo reversión': b.motivo_reversion }; });
  X.utils.book_append_sheet(wb, sheet(X, rows, [16, 12, 12, 34, 14, 14, 16, 20, 12, 12, 22, 40, 18, 20, 20, 9, 12, 30]), 'Bajas');
  X.writeFile(wb, `Historial_Bajas_${todayISO()}.xlsx`, { cellDates: true });
}

const trSt = { q: '', lugar: '', tipo: '', desde: '', hasta: '' };
routes.traslados = () => {
  const pend = (DB.t.traslados || []).filter(pendienteRetorno);
  view().innerHTML = `
  <div class="head"><div><h1 class="title">Traslados</h1><p class="sub">Registro de cada movimiento de equipos entre lugares, con su acta.</p></div>
  <div class="toolbar" style="margin:0"><button class="btn primary" id="newTr">+ Registrar traslado</button></div></div>
  ${pend.length ? `<div class="card" style="margin-bottom:16px;border-color:#e2c26b;background:#fffbf0"><h2>Pendientes de retorno (${pend.length})</h2>${trasTable(pend, true)}</div>` : ''}
  <div class="toolbar">
    <input type="search" id="tq" placeholder="Equipo, activo, serie, persona o motivo" value="${esc(trSt.q)}">
    <select id="tl">${lugarOpts(trSt.lugar).replace('— Sin lugar —', 'Desde o hacia cualquier lugar')}</select>
    <select id="tt">${opts(['Permanente', 'Temporal', 'Retorno'], trSt.tipo, 'Todos los tipos')}</select>
    <label class="muted">Desde <input type="date" id="td" value="${esc(trSt.desde)}"></label>
    <label class="muted">Hasta <input type="date" id="th" value="${esc(trSt.hasta)}"></label>
  </div><div id="trTbl"></div>`;
  const bind = (id, k) => $(id).oninput = e => { trSt[k] = e.target.value; drawTr(); };
  bind('#tq', 'q'); bind('#tl', 'lugar'); bind('#tt', 'tipo'); bind('#td', 'desde'); bind('#th', 'hasta');
  $('#newTr').onclick = elegirParaTraslado;
  bindTras(view());
  drawTr();
};
function trRows() {
  const q = norm(trSt.q);
  return (DB.t.traslados || []).filter(t => {
    const e = IX.equipo[t.equipo_id] || {}, a = IX.activo[t.activo_id] || {};
    if (q && !norm(`${t.equipo_id} ${a.nombre} ${e.serie} ${e.marca} ${e.modelo} ${t.motivo} ${t.solicitado_por} ${t.entregado_por} ${t.recibido_por} ${t.lote}`).includes(q)) return false;
    if (trSt.lugar && t.desde !== trSt.lugar && t.hacia !== trSt.lugar) return false;
    if (trSt.tipo && t.tipo !== trSt.tipo) return false;
    if (trSt.desde && t.fecha < trSt.desde) return false;
    if (trSt.hasta && t.fecha > trSt.hasta) return false;
    return true;
  });
}
function drawTr() {
  const rows = trRows(), el = $('#trTbl');
  el.innerHTML = trasTable(rows, true) + `<div class="count">${rows.length} registro(s) · ${new Set(rows.map(r => r.lote)).size} acta(s)</div>`;
  bindTras(el);
}
function elegirParaTraslado() {
  openModal(`<h2>Registrar traslado</h2><p class="muted">Elige el activo y en el siguiente paso marcas qué equipos se mueven.</p>
  <div class="form" style="grid-template-columns:1fr"><label>Activo<select id="selA">${opts(DB.t.activos.filter(a => (IX.eqBy[a.id] || []).length).map(a => [a.id, `${a.id} · ${a.nombre} (${(IX.eqBy[a.id] || []).length})`]), '', 'Elegir activo…')}</select></label></div>
  <div class="form-actions"><button class="btn" data-close>Cancelar</button><button class="btn primary" id="sig">Siguiente</button></div>`, card => {
    $('#sig', card).onclick = () => { const id = $('#selA', card).value; if (!id) return toast('Elige un activo', 'error'); trasladoForm({ activoId: id, equipoIds: [] }); };
  });
}
async function actaTraslado(lote) {
  const rows = (DB.t.traslados || []).filter(t => t.lote === lote).sort((a, b) => a.equipo_id.localeCompare(b.equipo_id, 'es', { numeric: true }));
  if (!rows.length) { view().innerHTML = '<div class="empty">Acta no encontrada</div>'; return; }
  const t = rows[0];
  const firma = await DB.fileUrl(DB.cfg('firma')), logo = await logoUrl();
  const firmaEntrega = firma && t.entregado_por && norm(t.entregado_por) === norm(DB.cfg('responsable'));
  view().innerHTML = `<div class="print-tools no-print"><a class="btn" href="#/traslados">← Volver</a><button class="btn primary" onclick="window.print()">Imprimir / Guardar PDF</button><span class="muted">Acta ${esc(lote)} · ${rows.length} equipo(s)</span></div>
  <div class="ficha acta">
    <div class="fhead">${logo ? `<img src="${logo}" alt="">` : `<span class="inst">${esc(DB.cfg('institucion') || 'INACAP')}</span>`}</div>
    <table><tr><td class="ttl" colspan="4">ACTA DE TRASLADO DE EQUIPOS</td></tr>
      <tr><td class="k">N° ACTA</td><td>${esc(lote)}</td><td class="k">FECHA</td><td>${fmtD(t.fecha).replace(/-/g, '/')}</td></tr>
      <tr><td class="k">ÁREA</td><td>${esc(DB.cfg('area') || '')}</td><td class="k">SEDE</td><td>${esc(DB.cfg('sede') || '')}</td></tr>
      <tr><td class="k">TIPO</td><td>${esc((t.tipo || '').toUpperCase())}${t.tipo === 'Temporal' && t.fecha_retorno ? ' · RETORNO ' + fmtD(t.fecha_retorno).replace(/-/g, '/') : ''}</td><td class="k">DESTINO</td><td><b>${esc(lugarNombre(t.hacia))}</b></td></tr>
      <tr><td class="k">MOTIVO</td><td colspan="3">${esc(t.motivo || '')}</td></tr>
      <tr><td class="k">SOLICITADO POR</td><td colspan="3">${esc(t.solicitado_por || '')}</td></tr></table>
    <table class="hist"><thead><tr><th>N°</th><th>ID</th><th>EQUIPO</th><th>MARCA / MODELO</th><th>SERIE</th><th>CÓDIGO INVENTARIO</th><th>DESDE</th><th>HACIA</th></tr></thead><tbody>
    ${rows.map((r, i) => { const e = IX.equipo[r.equipo_id] || {}; return `<tr><td>${i + 1}</td><td>${esc(r.equipo_id)}</td><td>${esc((IX.activo[r.activo_id] || {}).nombre || '')}</td><td>${esc([e.marca, e.modelo].filter(Boolean).join(' / '))}</td><td>${esc(e.serie || '')}</td><td>${esc(e.codigo_inventario || '')}</td><td>${esc(r.desde || '')}</td><td>${esc(r.hacia)}</td></tr>`; }).join('')}
    </tbody></table>
    ${t.observaciones ? `<table><tr><td class="k" style="width:20%">OBSERVACIONES</td><td>${esc(t.observaciones)}</td></tr></table>` : ''}
    <div class="firmas">
      <div class="firma">${firmaEntrega ? `<img src="${firma}" alt="Firma">` : '<div style="height:18mm"></div>'}<div class="line">${esc(t.entregado_por || '')}</div><div>Entregado por</div></div>
      <div class="firma"><div style="height:18mm"></div><div class="line">${esc(t.recibido_por || '')}</div><div>Recibido por</div></div>
    </div>
  </div>`;
}
async function exportTraslados() {
  const X = await xlsx(), wb = X.utils.book_new();
  const rows = [...(DB.t.traslados || [])].sort((a, b) => b.fecha.localeCompare(a.fecha)).map(t => { const e = IX.equipo[t.equipo_id] || {}; return {
    'Acta': t.lote, 'Fecha': dCell(t.fecha), 'Tipo': t.tipo, 'ID equipo': t.equipo_id, 'Activo': (IX.activo[t.activo_id] || {}).nombre, 'Marca': e.marca, 'Modelo': e.modelo, 'Serie': e.serie,
    'Código inventario': e.codigo_inventario, 'Desde': t.desde, 'Hacia': t.hacia, 'Retorno estimado': dCell(t.fecha_retorno), 'Pendiente de retorno': pendienteRetorno(t) ? 'Sí' : '',
    'Motivo': t.motivo, 'Solicitado por': t.solicitado_por, 'Entregado por': t.entregado_por, 'Recibido por': t.recibido_por, 'Observaciones': t.observaciones }; });
  X.utils.book_append_sheet(wb, sheet(X, rows, [16, 12, 11, 12, 34, 14, 14, 16, 20, 12, 12, 12, 10, 24, 20, 20, 20, 30]), 'Traslados');
  X.writeFile(wb, `Traslados_${todayISO()}.xlsx`, { cellDates: true });
}

// =====================================================================
// EGRESOS E INGRESOS DE EQUIPOS (salidas de la sede con guía de despacho)
// =====================================================================
const mvSt = { q: '', anio: '', estado: '', guia: '' };
const lineaEquipo = e => { const a = IX.activo[e.activo_id] || {}; return [String(a.nombre || '').toUpperCase(), e.marca, e.modelo, 'ID ' + (e.codigo_inventario || e.id)].filter(Boolean).join(' '); };
const mvPend = m => !m.fecha_ingreso;
routes.egresos = () => {
  if (DB.faltaMov) { view().innerHTML = `<h1 class="title">Egresos e ingresos</h1><div class="card"><b>Falta crear la tabla de movimientos en la base de datos.</b></div>`; return; }
  const M = DB.t.movimientos || [];
  const anios = [...new Set(M.map(m => m.fecha_egreso.slice(0, 4)))].sort().reverse();
  const pend = M.filter(mvPend).length, anioAct = todayISO().slice(0, 4);
  view().innerHTML = `
  <div class="head"><div><h1 class="title">Egresos e ingresos</h1><p class="sub">Registro general de equipos y materiales que salen y vuelven a la sede, con respaldo de la guía de despacho.</p></div>
  <div class="toolbar" style="margin:0"><button class="btn primary" id="newMv">+ Registrar egreso</button></div></div>
  <div class="kpis" style="margin-bottom:16px">
    <div class="kpi"><div class="n">${pend}</div><div class="l">Fuera de la sede (sin ingreso)</div></div>
    <div class="kpi"><div class="n">${M.filter(m => m.fecha_egreso.startsWith(anioAct)).length}</div><div class="l">Egresos ${anioAct}</div></div>
    <div class="kpi"><div class="n">${M.filter(m => m.guia_path).length}</div><div class="l">Con guía adjunta</div></div>
    <div class="kpi"><div class="n">${M.length}</div><div class="l">Registros totales</div></div></div>
  <div class="toolbar">
    <input type="search" id="mq" placeholder="Equipo, código, responsable, motivo o N° guía" value="${esc(mvSt.q)}">
    <select id="ma">${opts(anios, mvSt.anio, 'Todos los años')}</select>
    <select id="me">${opts([['pend', 'Fuera de la sede (sin ingreso)'], ['dev', 'Ya ingresados']], mvSt.estado, 'Todos')}</select>
    <select id="mg">${opts([['con', 'Con guía adjunta'], ['sin', 'Sin guía adjunta']], mvSt.guia, 'Con y sin guía')}</select>
  </div><div id="mvTbl"></div>`;
  $('#newMv').onclick = () => movForm();
  const bind = (id, k) => $(id).oninput = ev => { mvSt[k] = ev.target.value; drawMov(); };
  bind('#mq', 'q'); bind('#ma', 'anio'); bind('#me', 'estado'); bind('#mg', 'guia');
  drawMov();
};
function drawMov() {
  const q = norm(mvSt.q);
  const rows = [...(DB.t.movimientos || [])].filter(m => (!mvSt.anio || m.fecha_egreso.startsWith(mvSt.anio)) && (!mvSt.estado || (mvSt.estado === 'pend') === mvPend(m))
    && (!mvSt.guia || (mvSt.guia === 'con') === !!m.guia_path) && (!q || norm(`${m.equipos_texto} ${m.responsable} ${m.observaciones} ${m.guia_numero} ${(m.equipo_ids || []).join(' ')}`).includes(q)))
    .sort((x, y) => y.fecha_egreso.localeCompare(x.fecha_egreso) || y.id - x.id);
  const el = $('#mvTbl');
  el.innerHTML = `<div class="tbl-wrap"><table class="tbl"><thead><tr><th class="c">Egreso</th><th class="c">Ingreso</th><th>Equipos / materiales</th><th>Responsable</th><th class="hide-m">Observaciones</th><th>Guía de despacho</th><th></th></tr></thead><tbody>
  ${rows.map(m => { const ls = String(m.equipos_texto || '').split('\n').filter(l => l.trim() && !/^\d+ \d+ \d+$/.test(l.trim()));
    return `<tr><td class="c">${fmtD(m.fecha_egreso)}</td><td class="c">${m.fecha_ingreso ? fmtD(m.fecha_ingreso) : `<span class="chip st-porvencer">Fuera</span><div><button class="btn sm" data-ing="${m.id}" style="margin-top:4px">Registrar ingreso</button></div>`}</td>
    <td class="nm" style="max-width:360px">${esc(ls.slice(0, 2).join(' · '))}${ls.length > 2 ? ` <span class="muted">+${ls.length - 2} más</span>` : ''}</td><td>${esc(m.responsable)}</td><td class="hide-m">${esc(m.observaciones || '')}</td>
    <td style="white-space:nowrap">${m.guia_numero ? `N° ${esc(m.guia_numero)}<br>` : ''}${m.guia_path ? `<button class="btn sm" data-f="${esc(m.guia_path)}">Ver guía</button>` : '<span class="muted">Sin archivo</span>'}${m.guia_retorno_path ? ` <button class="btn sm" data-f="${esc(m.guia_retorno_path)}">Retorno</button>` : ''}</td>
    <td><button class="btn sm" data-ed="${m.id}">Editar</button></td></tr>`; }).join('')}
  </tbody></table>${rows.length ? '' : '<div class="empty">Sin registros</div>'}</div><div class="count">${rows.length} registro(s)</div>`;
  const byId = id => (DB.t.movimientos || []).find(m => String(m.id) === String(id));
  $$('[data-ed]', el).forEach(b => b.onclick = () => movForm(byId(b.dataset.ed)));
  $$('[data-ing]', el).forEach(b => b.onclick = () => ingresoForm(byId(b.dataset.ing)));
  $$('[data-f]', el).forEach(b => b.onclick = () => guard(async () => { const u = await DB.fileUrl(b.dataset.f); u ? window.open(u, '_blank') : toast('No se encontró el archivo', 'error'); }));
}
function movForm(m, preEq) {
  const nuevo = !m; m = m || { fecha_egreso: todayISO(), equipo_ids: [] };
  const ids = [...(m.equipo_ids || [])];
  const resp = [...new Set((DB.t.movimientos || []).map(x => x.responsable).filter(Boolean))].sort();
  openModal(`<h2>${nuevo ? 'Registrar egreso' : 'Editar egreso / ingreso'}</h2>
  <form class="form" id="mf">
    <label>Fecha de egreso (préstamo)<input type="date" name="fecha_egreso" required value="${esc(m.fecha_egreso)}"></label>
    <label>Responsable del equipo<input name="responsable" required value="${esc(m.responsable || '')}" list="respList"><datalist id="respList">${opts(resp)}</datalist></label>
    <div class="full" style="grid-column:1/-1"><label style="margin-bottom:4px">Equipos del sistema (opcional)</label>
      <div style="display:flex;gap:8px"><input id="mvEq" list="mvEqList" placeholder="Busca por ID, serie, código o nombre y presiona Agregar" style="flex:1;padding:8px 10px;border:1px solid var(--line2);border-radius:8px"><datalist id="mvEqList">${eqVivos().map(e => `<option value="${esc(e.id + ' · ' + ((IX.activo[e.activo_id] || {}).nombre || '') + (e.serie ? ' · S/N ' + e.serie : '') + (e.codigo_inventario ? ' · ' + e.codigo_inventario : ''))}">`).join('')}</datalist><button type="button" class="btn" id="mvAdd">Agregar</button></div>
      <div id="mvIds" class="muted" style="margin-top:6px;font-size:12.5px"></div></div>
    <label class="full">Equipos / materiales (un ítem por línea, como en la guía)<textarea name="equipos_texto" required style="min-height:120px">${esc(m.equipos_texto || '')}</textarea></label>
    <label class="full">Observaciones (motivo, destino)<input name="observaciones" value="${esc(m.observaciones || '')}" placeholder="Ej: Feria de ciencias Liceo …, Calibraciones 2026"></label>
    <label>N° guía de despacho<input name="guia_numero" value="${esc(m.guia_numero || '')}"></label>
    <label>Guía de despacho emitida (PDF o foto)${m.guia_path ? ' · ya adjunta, sube otra para reemplazar' : ''}<input type="file" name="guia" accept=".pdf,image/*"></label>
    <label>Fecha de devolución (ingreso)<input type="date" name="fecha_ingreso" value="${esc(m.fecha_ingreso || '')}"><span class="muted" style="font-size:12px">Déjala vacía si el equipo aún no vuelve</span></label>
    <label>Guía / respaldo del retorno (opcional)${m.guia_retorno_path ? ' · ya adjunto' : ''}<input type="file" name="guia_ret" accept=".pdf,image/*"></label>
  </form>
  <div class="form-actions">${nuevo ? '' : '<button class="btn danger" id="del" style="margin-right:auto">Eliminar</button>'}<button class="btn" data-close>Cancelar</button><button class="btn primary" id="ok">Guardar</button></div>`, card => {
    const ta = $('[name=equipos_texto]', card);
    const drawIds = () => { $('#mvIds', card).innerHTML = ids.length ? 'Vinculados: ' + ids.map(i => `<span class="mono">${esc(i)}</span> <a href="javascript:void 0" data-x="${esc(i)}">✕</a>`).join(' · ') : 'Los equipos agregados desde aquí quedan vinculados a su ficha.';
      $$('[data-x]', card).forEach(a => a.onclick = () => { ids.splice(ids.indexOf(a.dataset.x), 1); drawIds(); }); };
    const addEq = id => { const e = IX.equipo[id]; if (!e) return toast('Elige un equipo de la lista', 'error'); if (!ids.includes(id)) { ids.push(id); ta.value = (ta.value.trim() ? ta.value.trim() + '\n' : '') + lineaEquipo(e); } $('#mvEq', card).value = ''; drawIds(); };
    $('#mvAdd', card).onclick = () => addEq(($('#mvEq', card).value.match(/^A-\d+-\d+/) || [])[0]);
    $('#mvEq', card).onkeydown = ev => { if (ev.key === 'Enter') { ev.preventDefault(); $('#mvAdd', card).click(); } };
    if (preEq) addEq(preEq); else drawIds();
    $('#ok', card).onclick = () => guard(async () => {
      const f = $('#mf', card); if (!f.reportValidity()) return;
      const fd = new FormData(f), v = k => (fd.get(k) || '').trim() || null;
      if (v('fecha_ingreso') && v('fecha_ingreso') < v('fecha_egreso') && !confirm('La fecha de devolución es anterior a la de egreso. ¿Guardar igual?')) return;
      const r = { fecha_egreso: v('fecha_egreso'), fecha_ingreso: v('fecha_ingreso'), responsable: v('responsable'), equipos_texto: fd.get('equipos_texto').trim(), equipo_ids: ids, observaciones: v('observaciones'), guia_numero: v('guia_numero') };
      const g = fd.get('guia'), gr = fd.get('guia_ret');
      if (g && g.size) { const old = m.guia_path; r.guia_path = await DB.uploadFile(g, 'guias'); if (old) await DB.removeFile(old).catch(() => { }); }
      if (gr && gr.size) { const old = m.guia_retorno_path; r.guia_retorno_path = await DB.uploadFile(gr, 'guias'); if (old) await DB.removeFile(old).catch(() => { }); }
      if (nuevo) await DB.insert('movimientos', r); else await DB.update('movimientos', m.id, r);
      closeModal(); reindex(); toast(nuevo ? 'Egreso registrado' : 'Registro actualizado'); render();
    });
    if (!nuevo) $('#del', card).onclick = () => guard(async () => {
      if (!confirm('¿Eliminar este registro de egreso/ingreso y sus guías adjuntas? No se puede deshacer.')) return;
      for (const pth of [m.guia_path, m.guia_retorno_path].filter(Boolean)) await DB.removeFile(pth).catch(() => { });
      await DB.remove('movimientos', m.id); closeModal(); reindex(); toast('Registro eliminado'); render();
    });
  });
}
function ingresoForm(m) {
  openModal(`<h2>Registrar ingreso</h2><p class="muted" style="margin-top:-8px">Egreso del ${fmtD(m.fecha_egreso)} · ${esc(m.responsable)}</p>
  <form class="form" id="if"><label>Fecha de devolución<input type="date" name="fecha" required value="${todayISO()}"></label>
  <label>Guía / respaldo del retorno (opcional)<input type="file" name="guia_ret" accept=".pdf,image/*"></label></form>
  <div class="form-actions"><button class="btn" data-close>Cancelar</button><button class="btn primary" id="ok">Guardar ingreso</button></div>`, card => {
    $('#ok', card).onclick = () => guard(async () => {
      const f = $('#if', card); if (!f.reportValidity()) return;
      const fd = new FormData(f), r = { fecha_ingreso: fd.get('fecha') };
      const gr = fd.get('guia_ret'); if (gr && gr.size) r.guia_retorno_path = await DB.uploadFile(gr, 'guias');
      await DB.update('movimientos', m.id, r); closeModal(); reindex(); toast('Ingreso registrado'); render();
    });
  });
}
// Separa el texto de equipos de un egreso en ítems (uno por fila). Si viene copiado de una guía, los ítems terminan en "1 0 0".
function itemsMov(t) {
  const ls = String(t || '').split('\n').map(x => x.trim()).filter(Boolean), qty = /^\d+ \d+ \d+$/;
  if (!ls.some(l => qty.test(l) || / \d+ \d+ \d+$/.test(l))) return ls.length ? ls : [''];
  const out = []; let cur = [];
  for (const l of ls) {
    if (qty.test(l)) { if (cur.length) out.push(cur.join(' ')); cur = []; continue; }
    const m = l.match(/^(.*?) \d+ \d+ \d+$/);
    if (m) { cur.push(m[1]); out.push(cur.join(' ')); cur = []; } else cur.push(l);
  }
  if (cur.length) out.push(cur.join(' '));
  return out;
}
async function exportEgresos(anio, asBlob, desde, hasta) {
  const rows = [...(DB.t.movimientos || [])].filter(m => (!anio || m.fecha_egreso.startsWith(anio)) && (!desde || m.fecha_egreso >= desde || !m.fecha_ingreso || m.fecha_ingreso >= desde) && (!hasta || m.fecha_egreso <= hasta)).sort((x, y) => x.fecha_egreso.localeCompare(y.fecha_egreso) || x.id - y.id);
  if (!rows.length && !asBlob) return toast('No hay registros para exportar', 'error');
  const cols = ['A', 'B', 'C', 'D', 'E'], styles = [2, 2, 4, 4, 2];
  let r = 5;
  const xml = rows.flatMap(m => itemsMov(m.equipos_texto).map(it => { r++; return xRow(r, cols, styles, [it, m.responsable, { d: m.fecha_egreso }, m.fecha_ingreso ? { d: m.fecha_ingreso } : '',
    [m.observaciones, m.guia_numero ? `Guía de despacho N° ${m.guia_numero}` : ''].filter(Boolean).join(' · ')], ''); })).join('');
  const ys = [...new Set(rows.map(m => m.fecha_egreso.slice(0, 4)))].sort(); if (!ys.length) ys.push(todayISO().slice(0, 4));
  const out = await xlsxPlantilla('plantillas/egresos.xlsx', 'xl/worksheets/sheet1.xml', xml, Math.max(r, 6), `Egresos_e_Ingresos_de_Equipos_de_Laboratorio-Taller_${ys.length > 1 ? ys[0] + '_-_' + ys[ys.length - 1] : ys[0]}.xlsx`, asBlob);
  if (asBlob) return out;
  toast(`Exportados ${rows.length} registros`);
}
async function zipGuias(anio) {
  const rows = (DB.t.movimientos || []).filter(m => (m.guia_path || m.guia_retorno_path) && (!anio || m.fecha_egreso.startsWith(anio)));
  if (!rows.length) return toast('No hay guías adjuntas para descargar', 'error');
  const JSZip = await vendor('js/vendor/jszip.min.js', 'JSZip'), zip = new JSZip();
  const paths = rows.flatMap(m => [m.guia_path, m.guia_retorno_path].filter(Boolean)), urls = await DB.fileUrls(paths);
  const limpia = t => String(t || '').replace(/[\\/:*?"<>|\n]+/g, '-').replace(/\s+/g, ' ').trim().slice(0, 60);
  let i = 0;
  for (const m of rows) for (const [pth, tipo] of [[m.guia_path, 'Guia'], [m.guia_retorno_path, 'Retorno']]) {
    if (!pth || !urls[pth]) continue;
    const b = await fetch(urls[pth]).then(x => x.ok ? x.blob() : null).catch(() => null); if (!b) continue;
    const ext = (pth.match(/\.[a-z0-9]+$/i) || [''])[0];
    zip.file(`${m.fecha_egreso.slice(0, 4)}/${m.fecha_egreso} ${tipo}${m.guia_numero ? ' N' + limpia(m.guia_numero) : ''} - ${limpia(m.responsable)}${ext}`, b); i++;
  }
  const blob = await zip.generateAsync({ type: 'blob' });
  const a = document.createElement('a'); a.href = URL.createObjectURL(blob); a.download = `Guias_de_despacho${anio ? '_' + anio : ''}_${todayISO()}.zip`; a.click();
  toast(`${i} guía(s) descargadas`);
}

// =====================================================================
// INFORMES DE NOVEDADES (formato institucional)
// =====================================================================
const TIPOS_NOV = [['FE', 'Falla de Equipos / Instrumentos / Software'], ['EQ', 'Falta Equipamiento'], ['IN', 'Falta de Insumos'], ['OT', 'Otros']];
const ESTADOS_NOV = ['Abierto', 'Informado', 'En gestión', 'Resuelto'];
const nvSt = { q: '', lugar: '', estado: '', anio: '' };
let TPL_NOV = null;
async function plantillaNov() {
  if (TPL_NOV) return TPL_NOV;
  const JSZip = await vendor('js/vendor/jszip.min.js', 'JSZip');
  const buf = await fetch('plantillas/informe_novedades.docx', { cache: 'no-cache' }).then(r => { if (!r.ok) throw new Error('Falta la plantilla del informe de novedades'); return r.arrayBuffer(); });
  return (TPL_NOV = buf);
}
function wrapTxt(t, n = 95) {
  const out = [];
  String(t || '').split('\n').forEach(par => { let l = ''; par.split(/\s+/).filter(Boolean).forEach(w => { if ((l + ' ' + w).trim().length > n) { out.push(l); l = w; } else l = (l + ' ' + w).trim(); }); out.push(l); });
  return out;
}
function novBodyXml(docXml, n) {
  const x = v => xEsc(v ?? '');
  const RUN = t => `<w:r><w:rPr><w:rFonts w:ascii="Calibri" w:hAnsi="Calibri" w:cs="Calibri"/><w:sz w:val="22"/></w:rPr><w:t xml:space="preserve">${x(t)}</w:t></w:r>`;
  const row = t => `<w:tr><w:trPr><w:trHeight w:val="374" w:hRule="exact"/></w:trPr><w:tc><w:tcPr><w:tcW w:w="8504" w:type="dxa"/><w:tcBorders><w:bottom w:val="single" w:sz="4" w:color="000000"/></w:tcBorders><w:vAlign w:val="bottom"/></w:tcPr><w:p><w:pPr><w:spacing w:before="0" w:after="0"/></w:pPr>${RUN(t)}</w:p></w:tc></w:tr>`;
  const lines = wrapTxt(n.descripcion); while (lines.length < 7) lines.push('');
  const desc = '<w:tbl><w:tblPr><w:tblW w:w="8504" w:type="dxa"/><w:tblBorders><w:top w:val="nil"/><w:left w:val="nil"/><w:bottom w:val="nil"/><w:right w:val="nil"/><w:insideH w:val="nil"/><w:insideV w:val="nil"/></w:tblBorders><w:tblLayout w:type="fixed"/><w:tblCellMar><w:left w:w="0" w:type="dxa"/><w:right w:w="0" w:type="dxa"/></w:tblCellMar></w:tblPr><w:tblGrid><w:gridCol w:w="8504"/></w:tblGrid>' + lines.map(row).join('') + '</w:tbl><w:p/>';
  const f = n.fecha || '';
  const v = { DOCENTE: n.docente, ASIGNATURA: n.asignatura, DD: f.slice(8, 10), MM: f.slice(5, 7), AA: f.slice(2, 4), HORARIO: n.horario, LAB: n.lugar };
  TIPOS_NOV.forEach(([k], i) => { v['X' + (i + 1)] = (n.tipos || []).includes(k) ? 'X' : ''; v['O' + (i + 1)] = (n.obs || {})[k] || ''; });
  let s = docXml;
  for (const [k, val] of Object.entries(v)) s = s.split(`{{${k}}}`).join(x(val));
  return s.replace('{{DESC}}', desc).replace('{{FIRMA}}', '');
}
async function docxNovedades(lista) {
  const JSZip = await vendor('js/vendor/jszip.min.js', 'JSZip');
  const zip = await JSZip.loadAsync(await plantillaNov());
  const xml = await zip.file('word/document.xml').async('string');
  const b0 = xml.indexOf('<w:body>') + 8, sp = xml.lastIndexOf('<w:sectPr');
  const head = xml.slice(0, b0), tail = xml.slice(sp);
  const cuerpo = n => { const t = novBodyXml(xml, n); return t.slice(t.indexOf('<w:body>') + 8, t.lastIndexOf('<w:sectPr')); };
  const vacia = { fecha: '', descripcion: 'Sin novedades registradas en el período.' };
  const partes = (lista.length ? lista : [vacia]).map(cuerpo);
  zip.file('word/document.xml', head + partes.join('<w:p><w:r><w:br w:type="page"/></w:r></w:p>') + tail);
  return zip.generateAsync({ type: 'blob', compression: 'DEFLATE', mimeType: 'application/vnd.openxmlformats-officedocument.wordprocessingml.document' });
}
const bajar = (blob, nombre) => { const a = document.createElement('a'); a.href = URL.createObjectURL(blob); a.download = nombre; a.click(); };
const tiposTxt = n => (n.tipos || []).map(k => (TIPOS_NOV.find(t => t[0] === k) || [, k])[1]).join(' · ');

routes.novedades = () => {
  if (DB.faltaNov) { view().innerHTML = `<h1 class="title">Informes de novedades</h1><div class="card"><b>Falta crear la tabla de novedades en la base de datos.</b></div>`; return; }
  const N = DB.t.novedades || [];
  const anios = [...new Set(N.map(n => n.fecha.slice(0, 4)))].sort().reverse();
  view().innerHTML = `
  <div class="head"><div><h1 class="title">Informes de novedades</h1><p class="sub">Problemas detectados en laboratorios y talleres. Cada novedad se puede descargar en el formato institucional "Informe de Novedades" para imprimir y firmar.</p></div>
  <div class="toolbar" style="margin:0"><button class="btn primary" id="nvNew">+ Registrar novedad</button></div></div>
  <div class="kpis" style="margin-bottom:16px">
    <div class="kpi"><div class="n">${N.filter(n => n.estado !== 'Resuelto').length}</div><div class="l">Pendientes (no resueltas)</div></div>
    <div class="kpi"><div class="n">${N.filter(n => n.fecha.startsWith(todayISO().slice(0, 4))).length}</div><div class="l">Novedades ${todayISO().slice(0, 4)}</div></div>
    <div class="kpi"><div class="n">${N.filter(n => n.estado === 'Resuelto').length}</div><div class="l">Resueltas</div></div>
    <div class="kpi"><div class="n">${N.length}</div><div class="l">Total</div></div></div>
  <div class="toolbar"><input type="search" id="nq" placeholder="Laboratorio, docente, problema…" value="${esc(nvSt.q)}">
    <select id="nl">${opts([...new Set(N.map(n => n.lugar).filter(Boolean))].sort(), nvSt.lugar, 'Todos los lugares')}</select>
    <select id="ne">${opts(ESTADOS_NOV, nvSt.estado, 'Todos los estados')}</select>
    <select id="na">${opts(anios, nvSt.anio, 'Todos los años')}</select></div>
  <div id="nvTbl"></div>`;
  $('#nvNew').onclick = () => novForm();
  const bind = (id, k) => $(id).oninput = ev => { nvSt[k] = ev.target.value; drawNov(); };
  bind('#nq', 'q'); bind('#nl', 'lugar'); bind('#ne', 'estado'); bind('#na', 'anio');
  drawNov();
};
function drawNov() {
  const q = norm(nvSt.q);
  const rows = [...(DB.t.novedades || [])].filter(n => (!nvSt.lugar || n.lugar === nvSt.lugar) && (!nvSt.estado || n.estado === nvSt.estado) && (!nvSt.anio || n.fecha.startsWith(nvSt.anio))
    && (!q || norm(`${n.lugar} ${n.docente} ${n.asignatura} ${n.descripcion} ${JSON.stringify(n.obs || {})}`).includes(q))).sort((a, b) => b.fecha.localeCompare(a.fecha) || b.id - a.id);
  const chip = e => `<span class="chip ${e === 'Resuelto' ? 'st-aldia' : e === 'Abierto' ? 'st-vencida' : 'st-porvencer'}">${esc(e || 'Abierto')}</span>`;
  const el = $('#nvTbl');
  el.innerHTML = `<div class="tbl-wrap"><table class="tbl"><thead><tr><th class="c">Fecha</th><th>Lugar</th><th>Problema</th><th class="hide-m">Docente</th><th>Estado</th><th>Respaldos</th><th></th></tr></thead><tbody>
  ${rows.map(n => `<tr><td class="c">${fmtD(n.fecha)}${n.horario ? `<div class="muted" style="font-size:12px">${esc(n.horario)}</div>` : ''}</td><td><b>${esc(n.lugar || '')}</b></td>
    <td class="nm" style="max-width:380px">${esc(tiposTxt(n))}<div class="muted" style="font-size:12.5px">${esc(String(n.descripcion || '').slice(0, 140))}</div></td><td class="hide-m">${esc(n.docente || '')}</td>
    <td>${chip(n.estado)}${n.fecha_resolucion ? `<div class="muted" style="font-size:12px">${fmtD(n.fecha_resolucion)}</div>` : ''}</td>
    <td>${(n.archivos || []).map((f, i) => `<button class="btn sm" data-f="${n.id}:${i}" title="${esc(f.nombre)}">${/\.pdf$/i.test(f.nombre) ? 'PDF' : /\.(msg|eml)$/i.test(f.nombre) ? 'Correo' : 'Foto'}</button>`).join(' ') || '<span class="muted">—</span>'}</td>
    <td style="white-space:nowrap"><button class="btn sm" data-doc="${n.id}">Formato Word</button> <button class="btn sm" data-ed="${n.id}">Editar</button></td></tr>`).join('')}
  </tbody></table>${rows.length ? '' : '<div class="empty">Sin novedades registradas</div>'}</div><div class="count">${rows.length} registro(s)</div>`;
  const byId = id => (DB.t.novedades || []).find(n => String(n.id) === String(id));
  $$('[data-ed]', el).forEach(b => b.onclick = () => novForm(byId(b.dataset.ed)));
  $$('[data-doc]', el).forEach(b => b.onclick = () => guard(async () => { const n = byId(b.dataset.doc); bajar(await docxNovedades([n]), `Informe de Novedades ${n.lugar || ''} ${n.fecha}.docx`); }));
  $$('[data-f]', el).forEach(b => b.onclick = () => guard(async () => { const [id, i] = b.dataset.f.split(':'); const f = byId(id).archivos[+i]; const u = await DB.fileUrl(f.path); u ? window.open(u, '_blank') : toast('No se encontró el archivo', 'error'); }));
}
function novForm(n) {
  const nuevo = !n; n = n || { fecha: todayISO(), horario: 'Diurno', docente: DB.cfg('responsable') || '', tipos: [], obs: {}, estado: 'Abierto', archivos: [] };
  const archivos = [...(n.archivos || [])];
  openModal(`<h2>${nuevo ? 'Registrar novedad' : 'Editar novedad'}</h2>
  <form class="form" id="nf">
    <label>Fecha<input type="date" name="fecha" required value="${esc(n.fecha)}"></label>
    <label>Horario<input name="horario" list="horList" value="${esc(n.horario || '')}"><datalist id="horList">${opts(['Diurno', 'Vespertino'])}</datalist></label>
    <label>Laboratorio / taller<select name="lugar" required>${lugarOpts(n.lugar || '')}</select></label>
    <label>Nombre docente (quien informa)<input name="docente" value="${esc(n.docente || '')}"></label>
    <label class="full">Asignatura / laboratorio<input name="asignatura" value="${esc(n.asignatura || '')}" placeholder="Ej: Laboratorio LEE o Taller de instrumentación y control"></label>
    <div class="full" style="grid-column:1/-1"><label style="margin-bottom:4px">Problema (marca uno o más y anota la observación)</label>
      ${TIPOS_NOV.map(([k, t]) => `<div style="display:flex;gap:10px;align-items:center;margin-bottom:6px"><label style="flex:0 0 300px;flex-direction:row;gap:6px;align-items:center"><input type="checkbox" name="tipo" value="${k}" ${(n.tipos || []).includes(k) ? 'checked' : ''}> ${esc(t)}</label><input name="obs_${k}" value="${esc((n.obs || {})[k] || '')}" placeholder="Observación" style="flex:1;padding:7px 9px;border:1px solid var(--line2);border-radius:8px"></div>`).join('')}</div>
    <label class="full">Descripción o sugerencia<textarea name="descripcion" style="min-height:90px">${esc(n.descripcion || '')}</textarea></label>
    <label>Informado a (correo)<input name="informado_a" value="${esc(n.informado_a || '')}" placeholder="Ej: Esteban Silva (CC: …)"></label>
    <label>Fecha en que se informó<input type="date" name="fecha_informe" value="${esc(n.fecha_informe || '')}"></label>
    <label>Estado<select name="estado">${opts(ESTADOS_NOV, n.estado || 'Abierto')}</select></label>
    <label>Fecha de resolución<input type="date" name="fecha_resolucion" value="${esc(n.fecha_resolucion || '')}"></label>
    <label class="full">Solución / respuesta<input name="resolucion" value="${esc(n.resolucion || '')}"></label>
    <div class="full" style="grid-column:1/-1"><label style="margin-bottom:4px">Respaldos (opcional)</label>
      <div id="nfArch" class="muted" style="font-size:12.5px;margin-bottom:6px"></div><input type="file" name="files" multiple accept=".pdf,image/*,.msg,.eml"></div>
  </form>
  <div class="form-actions">${nuevo ? '' : '<button class="btn danger" id="del" style="margin-right:auto">Eliminar</button>'}<button class="btn" data-close>Cancelar</button><button class="btn" id="okDoc">Guardar y descargar formato</button><button class="btn primary" id="ok">Guardar</button></div>`, card => {
    const drawA = () => { $('#nfArch', card).innerHTML = archivos.length ? archivos.map((f, i) => `${esc(f.nombre)} <a href="javascript:void 0" data-x="${i}">✕</a>`).join(' · ') : 'Sin respaldos adjuntos';
      $$('[data-x]', card).forEach(a => a.onclick = () => { archivos.splice(+a.dataset.x, 1); drawA(); }); };
    drawA();
    const guardar = async () => {
      const f = $('#nf', card); if (!f.reportValidity()) return null;
      const fd = new FormData(f), v = k => (fd.get(k) || '').trim() || null;
      const tipos = fd.getAll('tipo'), obs = {}; TIPOS_NOV.forEach(([k]) => { const o = v('obs_' + k); if (o) obs[k] = o; });
      if (!tipos.length && !v('descripcion')) { toast('Marca un problema o escribe la descripción', 'error'); return null; }
      for (const file of fd.getAll('files').filter(x => x && x.size)) archivos.push({ path: await DB.uploadFile(file, 'novedades'), nombre: file.name });
      const r = { fecha: v('fecha'), horario: v('horario'), lugar: v('lugar'), docente: v('docente'), asignatura: v('asignatura'), tipos, obs, descripcion: v('descripcion'),
        informado_a: v('informado_a'), fecha_informe: v('fecha_informe'), estado: v('estado') || 'Abierto', fecha_resolucion: v('fecha_resolucion'), resolucion: v('resolucion'), archivos };
      let res; if (nuevo) { res = await DB.insert('novedades', r); } else { await DB.update('novedades', n.id, r); res = { ...n, ...r }; }
      closeModal(); reindex(); render(); toast(nuevo ? 'Novedad registrada' : 'Novedad actualizada');
      return Array.isArray(res) ? res[0] : (res || r);
    };
    $('#ok', card).onclick = () => guard(guardar);
    $('#okDoc', card).onclick = () => guard(async () => { const r = await guardar(); if (r) bajar(await docxNovedades([r]), `Informe de Novedades ${r.lugar || ''} ${r.fecha}.docx`); });
    if (!nuevo) $('#del', card).onclick = () => guard(async () => {
      if (!confirm('¿Eliminar esta novedad y sus respaldos? No se puede deshacer.')) return;
      for (const f of n.archivos || []) await DB.removeFile(f.path).catch(() => { });
      await DB.remove('novedades', n.id); closeModal(); reindex(); render(); toast('Novedad eliminada');
    });
  });
}
// Importa una carpeta con la estructura Mes/Laboratorio/archivos y adjunta cada archivo a la novedad de ese lugar y mes
function importarRespNov() {
  const MESES_ES = { enero: 1, febrero: 2, marzo: 3, abril: 4, mayo: 5, junio: 6, julio: 7, agosto: 8, septiembre: 9, octubre: 10, noviembre: 11, diciembre: 12 };
  const inp = document.createElement('input'); inp.type = 'file'; inp.webkitdirectory = true; inp.multiple = true;
  inp.onchange = () => guard(async () => {
    const files = [...inp.files].filter(f => /\.(pdf|jpe?g|png|msg|eml)$/i.test(f.name));
    const lug = DB.t.lugares.map(l => l.codigo);
    const plan = [];
    for (const f of files) {
      const parts = (f.webkitRelativePath || f.name).split('/');
      const mesN = parts.map(p => MESES_ES[norm(p).replace(/\s.*/, '')]).find(Boolean);
      const labTok = parts.slice(0, -1).map(p => norm(p).toUpperCase().split(/[\s_-]+/)[0].replace(/^LUM$/, 'TUM')).reverse().find(t => lug.includes(t));
      const dia = (parts.join(' ').match(/(\d{2})[-_](\d{2})[-_](\d{4})/) || []);
      let cand = (DB.t.novedades || []).filter(n => n.lugar === labTok && (!mesN || +n.fecha.slice(5, 7) === mesN));
      if (cand.length > 1 && dia[1]) { const c2 = cand.filter(n => n.fecha === `${dia[3]}-${dia[2]}-${dia[1]}`); if (c2.length) cand = c2; }
      const n = cand.length === 1 ? cand[0] : null;
      if (n && !(n.archivos || []).some(a => a.nombre === f.name)) plan.push([n, f]);
    }
    if (!plan.length) return toast('No encontré archivos nuevos que calcen con novedades registradas (se busca por mes y laboratorio)', 'error');
    if (!confirm(`Se adjuntarán ${plan.length} archivos a ${new Set(plan.map(p => p[0].id)).size} novedades. ¿Continuar?`)) return;
    const box = document.createElement('div'); $('#nvTbl').before(box);
    box.innerHTML = `<div class="prog" style="margin:12px 0"><div class="prog-bar"><span id="nib"></span></div><div id="nit" class="muted" style="margin-top:6px"></div></div>`;
    for (let i = 0; i < plan.length; i++) {
      const [n, f] = plan[i];
      $('#nib').style.width = ((i + 1) / plan.length * 100).toFixed(1) + '%'; $('#nit').textContent = `${i + 1} de ${plan.length} · ${n.lugar} ${fmtD(n.fecha)} · ${f.name}`;
      n.archivos = [...(n.archivos || []), { path: await DB.uploadFile(f, 'novedades'), nombre: f.name }];
      await DB.update('novedades', n.id, { archivos: n.archivos });
    }
    toast(`${plan.length} respaldos adjuntados`); reindex(); render();
  });
  inp.click();
}
// Consolidado de informe de novedades del período (formato institucional en Excel)
async function exportNovedadesGeneral(desde, hasta) {
  const lista = (DB.t.novedades || []).filter(n => enRango(n.fecha, desde, hasta)).sort((a, b) => a.fecha.localeCompare(b.fecha) || a.id - b.id);
  const f = iso => iso.split('-').reverse().join('-');
  const cols = ['A', 'B', 'C', 'D', 'E'], styles = [5, 6, 7, 10, 9];
  let r = 10;
  const xml = lista.map(n => { r++; return xRow(r, cols, styles, [{ d: n.fecha }, n.lugar || '', n.descripcion || Object.values(n.obs || {}).join(' · '), '',
    n.estado === 'Resuelto' ? (n.fecha_resolucion ? f(n.fecha_resolucion) : 'Resuelto') : '*'], 'ht="24.95" customHeight="1"'); }).join('');
  const blob = await xlsxPlantilla('plantillas/novedades.xlsx', 'xl/worksheets/sheet1.xml', xml, Math.max(r, 11), '', true, { PERIODO: `${f(desde)} / ${f(hasta)}` });
  return { lista, blob };
}

// =====================================================================
// ENTREGA SEMESTRAL: una carpeta por área con plan, inventario, informe de novedades, egresos/ingresos y fichas
// =====================================================================
const limpiaNom = t => String(t || '').replace(/[\\/:*?"<>|\r\n]+/g, ' ').replace(/\s+/g, ' ').trim().slice(0, 90);
function nombreFicha(e) {
  const a = IX.activo[e.activo_id] || {};
  const cod = String(e.codigo_inventario || '').split('\n')[0].trim();
  return `${limpiaNom(a.nombre || e.activo_id)} - ${limpiaNom(cod || e.id)}`;
}
function aniosEntrega() { const ys = new Set([todayISO().slice(0, 4)]); (DB.t.novedades || []).forEach(n => ys.add(n.fecha.slice(0, 4))); (DB.t.movimientos || []).forEach(m => ys.add(m.fecha_egreso.slice(0, 4))); return [...ys].sort().reverse(); }
function semestreActual() { const t = todayISO(), y = t.slice(0, 4); return { desde: +t.slice(5, 7) <= 6 ? `${y}-01-01` : `${y}-07-01`, hasta: t }; }
const enRango = (f, d, h) => f && f >= d && f <= h;

async function exportEntrega(desde, hasta, areasSel, boxSel = '#zipProg') {
  if (!areasSel.length) return toast('Marca al menos un área', 'error');
  if (desde > hasta) return toast('La fecha "desde" es posterior a "hasta"', 'error');
  const box = $(boxSel);
  box.innerHTML = `<div class="prog" style="margin:12px 0"><div class="prog-bar"><span id="zpb"></span></div><div id="zpt" class="muted" style="margin-top:6px">Preparando…</div></div>`;
  const paso = (p, t) => { $('#zpb').style.width = p.toFixed(1) + '%'; $('#zpt').textContent = t; };
  const D = await vendor('js/vendor/docx.umd.js', 'docx'), JSZip = await vendor('js/vendor/jszip.min.js', 'JSZip');
  const firma = await bufDe(DB.cfg('firma')).catch(() => null), logo = await bufLogo();
  const zip = new JSZip(), raiz = `Entrega_${desde.slice(0, 4)}`;
  paso(2, 'Informe de novedades…');
  const { lista: novs, blob: informe } = await exportNovedadesGeneral(desde, hasta);
  paso(5, 'Egresos e ingresos…');
  const egr = await exportEgresos(desde.slice(0, 4), true);
  const total = areasSel.reduce((n, ar) => n + eqVivos().filter(e => tieneArea(e, ar)).length, 0);
  const cache = {}; let hechas = 0;
  for (const ar of areasSel) {
    const nomA = AREA_CARPETA[ar][0], dir = `${raiz}/${limpiaNom(nomA)}`;
    paso(5 + 90 * hechas / Math.max(total, 1), `${nomA}: plan e inventario…`);
    zip.file(`${dir}/Plan de Mantención - ${limpiaNom(nomA)}.xlsx`, await exportPlan(ar, true));
    zip.file(`${dir}/Inventario - ${limpiaNom(nomA)}.xlsx`, await exportInventario(ar, true));
    zip.file(`${dir}/Informe de Novedades (general).xlsx`, informe);
    zip.file(`${dir}/Egresos e Ingresos (general).xlsx`, egr);
    const eqs = eqVivos().filter(e => tieneArea(e, ar)).sort((x, y) => nombreFicha(x).localeCompare(nombreFicha(y), 'es', { numeric: true }));
    const usados = {};
    for (const e of eqs) {
      let n = nombreFicha(e), k = n.toLowerCase();
      usados[k] = (usados[k] || 0) + 1; if (usados[k] > 1) n += ` (${usados[k]})`;
      cache[e.id] = cache[e.id] || await D.Packer.toBlob(fichaDocx(D, e, firma, logo));
      zip.file(`${dir}/Fichas/${n}.docx`, cache[e.id]);
      hechas++;
      if (hechas % 5 === 0) { paso(5 + 90 * hechas / Math.max(total, 1), `${nomA}: ficha ${hechas} de ${total}`); await new Promise(r => setTimeout(r)); }
    }
  }
  paso(96, 'Comprimiendo…');
  const blob = await zip.generateAsync({ type: 'blob', compression: 'DEFLATE' }, m => $('#zpb').style.width = (96 + m.percent * 0.04).toFixed(1) + '%');
  const a = document.createElement('a'); a.href = URL.createObjectURL(blob); a.download = raiz + '.zip'; a.click();
  paso(100, `Listo: ${areasSel.length} área(s), ${hechas} fichas, ${novs.length} novedades${firma ? '' : ' · sin firma: súbela en Configuración'}.`);
}

// =====================================================================
// FICHAS E INFORMES
// =====================================================================
routes.fichas = () => {
  view().innerHTML = `<h1 class="title">Exportar e informes</h1><p class="sub">Todas las exportaciones del sistema están aquí: fichas Word/PDF, plan, inventario, calibraciones, traslados e historial. Lo que se abre en formato de impresión se guarda con "Imprimir" → "Guardar como PDF".</p>
  <div class="card" style="margin-bottom:16px;border-color:#9fb7e8"><h2>Entrega semestral</h2>
    <p class="muted">Genera un ZIP con una carpeta por área. Cada carpeta lleva: Plan de mantención del área, Inventario del área, Informe de novedades (general, Excel con fecha, laboratorio, problema y estado), Egresos e ingresos (general) y la carpeta <b>Fichas</b> con un Word por equipo, nombrado "Nombre del equipo - código". Un equipo de varias áreas va en cada una.</p>
    <div class="toolbar"><label class="muted">Año de novedades y egresos <select id="enY">${opts(aniosEntrega(), todayISO().slice(0, 4))}</select></label>
      ${Object.entries(AREAS).map(([k, v]) => `<label class="muted"><input type="checkbox" class="enA" value="${k}" checked> ${esc(v)}</label>`).join('')}</div>
    <div class="toolbar"><button class="btn dark" id="enGo">Generar entrega (ZIP)</button><button class="btn" id="enInf">Solo informe de novedades (Excel)</button>
      <select id="selArea">${areaOpts('', 'Ver fichas de un área…')}</select><button class="btn" id="aPrint">Ver / imprimir fichas del área (PDF)</button></div>
    <div id="zipProg"></div>
  </div>
  <div class="grid g2">
    <div class="card"><h2>Fichas de registro por equipo</h2><p class="muted">Formato "Ficha de registro de mantenimiento de equipo", una por equipo, con tu firma.</p>
      <div class="form" style="grid-template-columns:1fr"><label>Equipo<input id="fe" list="feList" placeholder="ID, serie, código o nombre"><datalist id="feList">${eqVivos().map(e => `<option value="${esc(e.id + ' · ' + ((IX.activo[e.activo_id] || {}).nombre || '') + (e.serie ? ' · S/N ' + e.serie : ''))}">`).join('')}</datalist></label>
      <button class="btn" id="goE">Ficha de este equipo</button>
      <label>Activo<select id="fa">${opts(DB.t.activos.map(a => [a.id, `${a.id} · ${a.nombre} (${(IX.eqBy[a.id] || []).length})`]), '', 'Elegir activo…')}</select></label>
      <button class="btn" id="goA">Fichas de este activo</button>
      <label>Lugar<select id="fl">${lugarOpts('').replace('— Sin lugar —', 'Elegir lugar…')}</select></label>
      <button class="btn" id="goL">Fichas de todos los equipos de este lugar</button>
      <button class="btn dark" id="goT">Todas las fichas (${eqVivos().length} equipos)</button></div></div>
    <div class="card"><h2>Informes generales</h2><p class="muted">Plan de mantención e inventario completos, listos para imprimir o exportar.</p>
      <div class="form" style="grid-template-columns:1fr">
      <a class="btn" href="#/imprimir/informe-plan">Plan de mantención (imprimir)</a>
      <button class="btn" id="xPlan">Plan de mantención (Excel)</button>
      <a class="btn" href="#/imprimir/informe-inventario/">Inventario general (imprimir)</a>
      <button class="btn" id="xInv">Inventario (Excel, formato oficial)</button>
      <button class="btn" id="xHist">Historial completo de mantenciones (Excel)</button>
      <button class="btn" id="xCal">Calibraciones (Excel)</button>
      <button class="btn" id="xTr">Registro de traslados (Excel)</button>
      <button class="btn" id="xBj">Historial de bajas (Excel)</button></div></div>
  </div>
  <div class="card" style="margin-top:16px"><h2>Egresos e ingresos de equipos</h2><p class="muted">Registro general en el formato oficial y respaldo de las guías de despacho adjuntas.</p>
    <div class="toolbar"><select id="egA">${opts([...new Set((DB.t.movimientos || []).map(m => m.fecha_egreso.slice(0, 4)))].sort().reverse(), '', 'Todos los años')}</select>
    <button class="btn" id="xEg">Egresos e ingresos (Excel, formato oficial)</button><button class="btn" id="zGuias">Guías de despacho (ZIP)</button></div>
  </div>`;
  $('#goA').onclick = () => $('#fa').value ? go('#/imprimir/activo/' + $('#fa').value) : toast('Elige un activo', 'error');
  $('#goL').onclick = () => $('#fl').value ? go('#/imprimir/lugar/' + encodeURIComponent($('#fl').value)) : toast('Elige un lugar', 'error');
  $('#goT').onclick = () => go('#/imprimir/todos');
  $('#goE').onclick = () => { const id = ($('#fe').value.match(/^A-\d+-\d+/) || [])[0]; id && DB.t.equipos.some(e => e.id === id) ? go('#/imprimir/equipo/' + id) : toast('Elige un equipo de la lista', 'error'); };
  $('#xCal').onclick = () => guard(exportCalibraciones); $('#xTr').onclick = () => guard(exportTraslados); $('#xBj').onclick = () => guard(exportBajas);
  $('#xEg').onclick = () => guard(() => exportEgresos($('#egA').value)); $('#zGuias').onclick = () => guard(() => zipGuias($('#egA').value));
  $('#xPlan').onclick = () => guard(() => exportPlan()); $('#xInv').onclick = () => guard(() => exportInventario()); $('#xHist').onclick = () => guard(exportHist);
  const selA = $('#selArea');
  $('#aPrint').onclick = () => selA.value ? go('#/imprimir/area/' + selA.value) : toast('Elige un área', 'error');
  $('#enInf').onclick = () => guard(async () => {
    const y = $('#enY').value, d = `${y}-01-01`, h = `${y}-12-31`;
    const { lista, blob } = await exportNovedadesGeneral(d, h);
    bajar(blob, `Informe_de_Novedades_${y}.xlsx`); toast(`Informe de novedades: ${lista.length} novedad(es)`);
  });
  $('#enGo').onclick = () => guard(() => exportEntrega(`${$('#enY').value}-01-01`, `${$('#enY').value}-12-31`, $$('.enA:checked').map(c => c.value)));
};

routes.imprimir = async (kind, arg) => {
  if (kind === 'informe-plan') return informePlan();
  if (kind === 'informe-inventario') return informeInv(arg || '');
  if (kind === 'acta') return actaTraslado(arg);
  if (kind === 'baja') return actaBaja(arg);
  let eqs = [];
  if (kind === 'equipo') eqs = [IX.equipo[arg]].filter(Boolean);
  if (kind === 'activo') eqs = IX.eqBy[arg] || [];
  if (kind === 'lugar') eqs = eqVivos().filter(e => e.lugar === arg);
  if (kind === 'todos') eqs = eqVivos();
  if (kind === 'area') eqs = eqVivos().filter(e => tieneArea(e, arg));
  eqs.sort((x, y) => x.id.localeCompare(y.id, 'es', { numeric: true }));
  const back = kind === 'equipo' ? `#/equipo/${arg}` : '#/fichas';
  const firma = await DB.fileUrl(DB.cfg('firma')), logo = await logoUrl();
  view().innerHTML = `<div class="print-tools no-print"><a class="btn" href="${back}">← Volver</a><button class="btn primary" onclick="window.print()">Imprimir / Guardar PDF</button>
   <span class="muted">${eqs.length} ficha(s)${firma ? '' : ' · <b>Sin firma cargada</b>: súbela en Configuración'}</span></div>
   ${eqs.length ? eqs.map(e => fichaHTML(e, firma, logo)).join('') : '<div class="empty">No hay equipos para imprimir</div>'}`;
};
// Mantención vigente desde la recepción: 1 año desde la primera fecha registrada (recepción); luego se recomienda mantención con el proveedor
function vigRecepcion(e) {
  // primero los registros hechos a este equipo (su recepción); si no hay, su fecha de llegada; si no, los registros del activo completo
  const propias = DB.t.mantenciones.filter(m => m.equipo_id === e.id).map(m => m.fecha).filter(Boolean).sort();
  const delActivo = mantDeEquipo(e).map(m => m.fecha).filter(Boolean).sort();
  const desde = propias[0] || e.fecha_llegada || delActivo[0] || null;
  if (!desde) return null;
  const meses = parseInt(DB.cfg('meses_vigencia_recepcion')) || 12;
  const hasta = addMonths(desde, meses), dias = daysTo(hasta), vigente = dias >= 0;
  return { desde, hasta, dias, vigente, meses,
    estado: vigente ? `VIGENTE (${dias} día${dias === 1 ? '' : 's'} restantes)` : 'VENCIDA – SE RECOMIENDA MANTENCIÓN CON EL PROVEEDOR' };
}
function vigTexto(e) {
  const v = vigRecepcion(e); if (!v) return '';
  if (!v.vigente && v.dias < -365) return ''; // vencida hace más de 1 año: no se muestra
  const f = iso => fmtD(iso).replace(/-/g, '/');
  return v.vigente ? `Mantención vigente hasta ${f(v.hasta)} (1 año desde recepción ${f(v.desde)}).` : `Mantención desde recepción vencida el ${f(v.hasta)}: se recomienda mantención con el proveedor.`;
}
function fichaHTML(e, firma, logo) {
  const a = IX.activo[e.activo_id] || {};
  const ms = mantDeEquipo(e).sort((x, y) => x.fecha.localeCompare(y.fecha));
  const na = v => v == null || v === '' ? 'NO APLICA' : esc(v);
  return `<div class="ficha">
    <div class="fhead">${logo ? `<img src="${logo}" alt="">` : `<span class="inst">${esc(DB.cfg('institucion') || 'INACAP')}</span>`}</div>
    <table><tr><td class="ttl" colspan="2">FICHA DE REGISTRO DE MANTENIMIENTO DE EQUIPO</td></tr>
      <tr><td class="k">NOMBRE DEL EQUIPO</td><td>${esc((a.nombre || '').toUpperCase())}</td></tr>
      <tr><td class="k">TIPO DE EQUIPO</td><td>ACTIVO</td></tr>
      <tr><td class="k">AREA</td><td>${esc(DB.cfg('area') || '')}</td></tr>
      <tr><td class="k">${esc((DB.cfg('etiqueta_fecha') || 'FECHA SOLICITUD MANTENIMIENTO').toUpperCase())}</td><td>${e.fecha_llegada ? fmtD(e.fecha_llegada).replace(/-/g, '/') : ''}</td></tr></table>
    <table><tr><td class="k" style="width:18%">MARCA</td><td style="width:32%">${esc(e.marca || '')}</td><td class="k" style="width:18%">MODELO</td><td>${esc(e.modelo || '')}</td></tr>
      <tr><td class="k">UBICACIÓN</td><td>${esc((e.lugar || ''))}</td><td class="k">SERIE</td><td>${esc(e.serie || '')}</td></tr></table>
    <table><tr><td class="k" style="width:18%">CODIGO INVENTARIO</td><td style="width:32%">${esc(e.codigo_inventario || '')}</td><td class="k" style="width:18%">CODIGO PROYECTO</td><td>${esc(e.codigo_proyecto || '')}</td></tr>
      <tr><td class="k">PERIODO CALIBRACIÓN</td><td>${e.calibracion ? esc((a.frecuencia_calib || 'Anual').toUpperCase()) : 'NO APLICA'}</td><td style="border:0"></td><td style="border:0"></td></tr></table>
    ${vigTexto(e) ? `<table><tr><td class="k" style="width:30%">MANTENCIÓN DESDE RECEPCIÓN</td><td>${esc(vigTexto(e))}</td></tr></table>` : ''}
    <table class="hist"><thead><tr><th colspan="6" style="height:5mm"></th></tr>
      <tr><th colspan="2">FECHA DE REALIZACIÓN<br>(DIA/MES/AÑO)</th><th rowspan="2">DESCRIPCION DE LA ACTIVIDAD</th><th rowspan="2">NOMBRE EMPRESA</th><th rowspan="2">ORDEN DE COMPRA</th><th rowspan="2">COSTO</th></tr>
      <tr><th style="width:13%">MANTENIMIENTO PREVENTIVO</th><th style="width:13%">MANTENIMIENTO CORRECTIVO</th></tr></thead><tbody>
      ${ms.map(m => `<tr><td>${m.tipo !== 'Correctiva' ? fmtD(m.fecha).replace(/-/g, '/') : ''}</td><td>${m.tipo === 'Correctiva' ? fmtD(m.fecha).replace(/-/g, '/') : ''}</td>
        <td class="desc">${esc(m.descripcion || '')}</td><td>${esc((m.empresa || '').toUpperCase())}</td><td>${na(m.orden_compra)}</td><td>${m.costo != null ? money(m.costo) : 'NO APLICA'}</td></tr>`).join('')}
      ${ms.length < 6 ? Array.from({ length: 6 - ms.length }, () => '<tr><td style="height:7mm"></td><td></td><td></td><td></td><td></td><td></td></tr>').join('') : ''}
    </tbody></table>
    <div class="firma">${firma ? `<img src="${firma}" alt="Firma">` : '<div style="height:18mm"></div>'}
      <div class="line nm">${esc(DB.cfg('responsable') || '')}</div><div class="cap">Nombre – Firma Colaborador</div></div>
  </div>`;
}
function informePlan() {
  const rows = sortRows(DB.t.activos.map(a => ({ ...a, ...IX.calc[a.id] })), 'nombre', 1);
  view().innerHTML = `<div class="print-tools no-print"><a class="btn" href="#/fichas">← Volver</a><button class="btn primary" onclick="window.print()">Imprimir / Guardar PDF</button><span class="muted">Sugerencia: imprimir en horizontal</span></div>
  <div class="informe"><h2>Plan de Mantención de Equipos de Laboratorio y Taller</h2><p>${esc(DB.cfg('sede') || '')} · Calculado al ${fmtD(todayISO())}</p>
  <table><thead><tr><th>Código PeopleSoft</th><th>Equipo</th><th>Frecuencia</th><th>Prioridad</th><th>Última mantención</th><th>Realizada por</th><th>Vence</th><th>Días</th><th>Estado</th><th>Calibración</th><th>Instructivo</th><th>Lugar</th><th>Exist.</th><th>Estándar</th></tr></thead><tbody>
  ${rows.map(r => `<tr><td>${esc(r.codigo_peoplesoft || '')}</td><td>${esc(r.nombre)}</td><td>${esc(r.frecuencia || '')}</td><td>${esc(r.prioridad || '')}</td><td>${fmtD(r.ult)}</td><td>${esc(r.ultM ? r.ultM.realizada_por || '' : '')}</td><td>${fmtD(r.prox)}</td><td>${diasTxt(r.dias)}</td><td>${EST[r.estado][0]}</td><td>${r.calibracion ? 'Aplica · ' + fmtD(r.proxCal) : 'No aplica'}</td><td>${esc(r.instructivo || '')}</td><td>${esc(r.lugar || '')}</td><td>${r.nEq}</td><td>${r.cantidad_estandar ?? ''}</td></tr>`).join('')}
  </tbody></table></div>`;
}
function informeInv(lugar) {
  const rows = sortRows(invRows(lugar), 'nombre', 1);
  view().innerHTML = `<div class="print-tools no-print"><a class="btn" href="#/fichas">← Volver</a><button class="btn primary" onclick="window.print()">Imprimir / Guardar PDF</button></div>
  <div class="informe"><h2>Inventario de Laboratorio/Taller — ${lugar ? esc(lugarNombre(lugar)) : 'General Área'}</h2><p>${esc(DB.cfg('sede') || '')} · ${fmtD(todayISO())}</p>
  <table><thead><tr><th>Código PeopleSoft</th><th>Equipo</th><th>Especificación técnica</th><th>Lugar</th><th>Cantidad</th><th>Estándar</th><th>Bueno</th></tr></thead><tbody>
  ${rows.map(r => `<tr><td>${esc(r.codigo || '')}</td><td>${esc(r.nombre)}</td><td>${esc(r.especificacion || '')}</td><td>${esc(lugar || r.lugar || '')}</td><td>${r.cant}</td><td>${r.estandar ?? ''}</td><td>${r.bueno || ''}</td></tr>`).join('')}
  </tbody></table></div>`;
}

// ---------- exportación Excel (SheetJS, se carga solo al exportar)
async function xlsx() { await loadScript('https://cdn.jsdelivr.net/npm/xlsx@0.18.5/dist/xlsx.full.min.js'); return window.XLSX; }
const dCell = iso => iso ? new Date(iso + 'T12:00:00') : null;
function sheet(X, rows, widths) { const ws = X.utils.json_to_sheet(rows, { cellDates: true }); ws['!cols'] = (widths || []).map(w => ({ wch: w })); return ws; }
// ---- Exportación con el formato oficial (plantillas/*.xlsx): mismas columnas, anchos, estilos y validaciones
let EXTRAS = null;
async function extrasPlantilla() { if (!EXTRAS) EXTRAS = await fetch('data/plantilla_extras.json').then(r => r.ok ? r.json() : {}).catch(() => ({})); return EXTRAS; }
const xEsc = v => String(v).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;').replace(/[\u0000-\u0008\u000B\u000C\u000E-\u001F]/g, '');
const xSerial = iso => Math.round((Date.UTC(+iso.slice(0, 4), +iso.slice(5, 7) - 1, +iso.slice(8, 10)) - Date.UTC(1899, 11, 30)) / 86400000);
// celda: valor (string/number), {f:'FORMULA'}, {d:'YYYY-MM-DD'} o vacío
function xCell(ref, st, v) {
  if (v == null || v === '') return `<c r="${ref}" s="${st}"/>`;
  if (typeof v === 'object' && v.f) return `<c r="${ref}" s="${st}"><f>${xEsc(v.f)}</f></c>`;
  if (typeof v === 'object' && v.d) return `<c r="${ref}" s="${st}"><v>${xSerial(v.d)}</v></c>`;
  if (typeof v === 'number' && isFinite(v)) return `<c r="${ref}" s="${st}"><v>${v}</v></c>`;
  return `<c r="${ref}" s="${st}" t="inlineStr"><is><t xml:space="preserve">${xEsc(v)}</t></is></c>`;
}
function xRow(r, cols, styles, vals, attrs) {
  return `<row r="${r}" spans="1:${cols.length}" ${attrs}>${cols.map((c, i) => xCell(c + r, typeof styles[i] === 'function' ? styles[i](vals[i]) : styles[i], vals[i])).join('')}</row>`;
}
async function xlsxPlantilla(url, sheetPath, rowsXml, last, nombre, asBlob, extra = {}) {
  const JSZip = await vendor('js/vendor/jszip.min.js', 'JSZip');
  const buf = await fetch(url, { cache: 'no-cache' }).then(r => { if (!r.ok) throw new Error('No se encontró la plantilla ' + url); return r.arrayBuffer(); });
  const zip = await JSZip.loadAsync(buf);
  const sh = await zip.file(sheetPath).async('string');
  let shx = sh; for (const [k, v] of Object.entries(extra)) shx = shx.split(`{{${k}}}`).join(xEsc(v));
  zip.file(sheetPath, shx.replace('{{ROWS}}', rowsXml).replace(/\{\{LAST\}\}/g, last).replace(/<f ca="1">TODAY\(\)<\/f><v>\d+<\/v>/, `<v>${xSerial(todayISO())}</v>`));
  const wb = await zip.file('xl/workbook.xml').async('string');
  zip.file('xl/workbook.xml', wb.replace(/\{\{LAST\}\}/g, last));
  const blob = await zip.generateAsync({ type: 'blob', compression: 'DEFLATE', mimeType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet' });
  if (asBlob) return blob;
  const a = document.createElement('a'); a.href = URL.createObjectURL(blob); a.download = nombre; a.click();
}
const codNum = c => { const l = DB.t.lugares.find(x => x.codigo === c); return l; };
function lugarPlan(c) { const l = codNum(c); if (!l) return c || ''; const n = l.codigo === 'PATIO DIDÁCTICO ER' ? 'Patio Didáctico ER' : l.codigo; return `${l.orden ?? ''}.- ${n}`; }
const LUG_INV = { TIED: '1.- TIED', LEE: '2.- LEE', LPMB: '3.- LPMB', TIC: '4.- TIC', LCEM: '5.- LCEM', LAU: '6.- LAU', LCP: '7.- LCP', TUM: '8.- TUM', LEDM: '9.- LEDM', 'PATIO DIDÁCTICO ER': '11.- PATIO DIDACTICO', 'PAÑOL': '12.- PAÑOL' };
const lugarInv = c => LUG_INV[c] || c || '';
const aplica = (a, area, flag) => ((a.areas || []).length ? tieneArea(a, area) : a[flag]) ? 'Aplica' : '';
const sinCod = c => !c || /^s\s*\/?\s*c\s*\/?\s*pd$/i.test(String(c).trim());
const nomArea = area => area ? '_' + AREA_CARPETA[area][0].replace(/\s+/g, '_') : '';

async function exportPlan(area, asBlob) {
  const ex = await extrasPlantilla();
  const acts = DB.t.activos.filter(a => !area || tieneArea(a, area)).sort((x, y) => x.nombre.localeCompare(y.nombre, 'es', { sensitivity: 'base' }));
  const cols = ['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z','AA','AB'];
  const chkSt = [17, 17, 18, 18, 18, 18, 17, 17, 17];
  const ap = v => v ? 129 : 27;
  const styles = [38, 39, 86, 40, 41, 41, 42, 43, 25, 71, 20, 20, 14, 15, 16, ...chkSt, 19, v => v ? 128 : 27, ap, ap];
  const avance = k => { const v = [k[0], k[6], k[8]].map(Number); return v.every(isFinite) ? Math.round((v[0] + v[1] + v[2]) / 3 * 1000) / 1000 : ''; };
  let r = 2;
  const xml = acts.map(a => {
    r++;
    const c = IX.calc[a.id] || {}, chk = (ex[a.id] || {}).chk || Array(9).fill(null);
    const cal = a.calibracion || (IX.eqBy[a.id] || []).some(e => e.calibracion);
    const vals = [a.codigo_peoplesoft || '', a.nombre, a.especificacion || '', c.ultM ? c.ultM.descripcion || '' : '', a.frecuencia || '', a.prioridad || '',
      c.ult ? { d: c.ult } : '', c.ultM ? (c.ultM.realizada_por || DB.cfg('responsable') || 'Jaime Jimenez') : '',
      c.prox ? { d: c.prox } : '', c.dias ?? '',
      cal ? 'Aplica Calibración' : 'No Aplica Calibración', a.instructivo || '', lugarPlan(a.lugar), c.nEq ?? 0, a.cantidad_estandar ?? '',
      ...chk.map(v => v == null ? '' : v), avance(chk),
      aplica(a, 'AER', 'carrera_ar'), aplica(a, 'EN', 'carrera_en'), aplica(a, 'ME', 'carrera_me')];
    return xRow(r, cols, styles, vals, 'ht="135" customHeight="1" thickTop="1" thickBot="1"');
  }).join('');
  const out = await xlsxPlantilla('plantillas/plan.xlsx', 'xl/worksheets/sheet1.xml', xml, Math.max(r, 3), `Plan_de_Mantencion${nomArea(area)}_${todayISO()}.xlsx`, asBlob);
  if (asBlob) return out;
  toast(`Plan exportado: ${acts.length} activos`);
}
async function exportInventario(area, asBlob) {
  area = area || '';
  const ex = await extrasPlantilla();
  const q0 = invSt.q; invSt.q = '';
  const rows = invRows('', area).filter(x => !area || x.cant > 0).sort((x, y) => x.nombre.localeCompare(y.nombre, 'es', { sensitivity: 'base' }));
  const cols = ['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P','Q','R'];
  const styles = [29, 38, 88, 97, 101, 28, 29, 28, 49, 58, 58, 29, 58, 30, 30, 31, 31, 30];
  let r = 5;
  const n0 = v => v ? v : '';
  const xml = rows.map(x => {
    r++; const a = x._a;
    const vals = [sinCod(x.codigo) ? 'SC/PD' : x.codigo, x.nombre, aplica(a, 'AER', 'carrera_ar'), aplica(a, 'EN', 'carrera_en'), aplica(a, 'ME', 'carrera_me'),
      x.especificacion || '', (ex[a.id] || {}).car || '', a.asignaturas || '', lugarInv(a.lugar), x.cant, x.necesaria ?? '', x.necesaria != null ? Math.max(x.necesaria - x.cant, 0) : '',
      n0(x.bueno), n0(x.rep), n0(x.malo), x.valor ?? '', x.valor != null ? Math.round(x.valor * x.cant * 100) / 100 : '', a.observaciones || ''];
    return xRow(r, cols, styles, vals, 'ht="60" customHeight="1"');
  }).join('');
  invSt.q = q0;
  const out = await xlsxPlantilla('plantillas/inventario.xlsx', 'xl/worksheets/sheet3.xml', xml, Math.max(r, 6), `Inventario_de_Laboratorio-Taller${nomArea(area)}_${todayISO()}.xlsx`, asBlob);
  if (asBlob) return out;
  toast(`Inventario exportado: ${rows.length} activos`);
}
async function exportHist() {
  const X = await xlsx(), wb = X.utils.book_new();
  const rows = [...DB.t.mantenciones].sort((x, y) => y.fecha.localeCompare(x.fecha)).map(m => ({ 'Fecha': dCell(m.fecha), 'Tipo': m.tipo, 'ID activo': m.activo_id, 'Activo': (IX.activo[m.activo_id] || {}).nombre,
    'ID equipo': m.equipo_id || 'Todo el activo', 'Descripción': m.descripcion, 'Realizada por': m.realizada_por, 'Empresa': m.empresa, 'Orden de compra': m.orden_compra, 'Costo': m.costo }));
  X.utils.book_append_sheet(wb, sheet(X, rows, [12, 12, 9, 34, 14, 50, 18, 14, 14, 10]), 'Historial');
  X.writeFile(wb, `Historial_Mantenciones_${todayISO()}.xlsx`, { cellDates: true });
}

// =====================================================================
// CONFIGURACIÓN
// =====================================================================
async function rutCard() {
  if (DB.mode !== 'supabase' || !$('#rutInfo')) return;
  const { data } = await DB.sb.from('login_rut').select('rut').limit(5);
  const actual = (data || [])[0];
  $('#rutInfo').innerHTML = actual ? `RUT vinculado: <b>${esc(fmtRut(actual.rut))}</b>` : 'Aún no tienes un RUT vinculado.';
  $('#rutDel').style.display = actual ? '' : 'none';
  $('#rutIn').onblur = () => { if ($('#rutIn').value) $('#rutIn').value = fmtRut($('#rutIn').value); };
  $('#rutSave').onclick = () => guard(async () => {
    const r = normRut($('#rutIn').value);
    if (!rutValido(r)) return toast('RUT inválido (revisa el dígito verificador)', 'error');
    if (actual) { const { error } = await DB.sb.from('login_rut').delete().eq('rut', actual.rut); if (error) throw error; }
    const { error } = await DB.sb.from('login_rut').insert({ rut: r, email: DB.user.email });
    if (error) throw new Error(error.code === '23505' ? 'Ese RUT ya está vinculado a otra cuenta' : error.message);
    $('#rutIn').value = ''; toast('RUT vinculado: ya puedes entrar con tu RUT'); rutCard();
  });
  $('#rutDel').onclick = () => guard(async () => { if (!confirm('¿Quitar el RUT vinculado? Tendrás que entrar con tu correo.')) return; const { error } = await DB.sb.from('login_rut').delete().eq('rut', actual.rut); if (error) throw error; toast('RUT desvinculado'); rutCard(); });
}
routes.config = async () => {
  const firma = await DB.fileUrl(DB.cfg('firma')), logo = await logoUrl();
  const f = k => esc(DB.cfg(k) || '');
  view().innerHTML = `<h1 class="title">Configuración</h1><p class="sub">Datos que aparecen en las fichas y listas del sistema.</p>
  <div class="grid g2">
    <div class="card"><h2>Responsable y ficha</h2><form class="form" id="fc" style="grid-template-columns:1fr">
      <label>Nombre del responsable (bajo la firma)<input name="responsable" value="${f('responsable')}"></label>
      <label>Cargo<input name="cargo" value="${f('cargo')}"></label>
      <label>Área (campo "AREA" de la ficha)<input name="area" value="${f('area')}"></label>
      <label>Sede<input name="sede" value="${f('sede')}"></label>
      <label>Etiqueta del campo de fecha del equipo<input name="etiqueta_fecha" value="${f('etiqueta_fecha') || 'FECHA SOLICITUD MANTENIMIENTO'}"></label>
      <label>Texto de la plantilla "preventiva con checklist"<textarea name="checklist" style="min-height:150px">${f('checklist')}</textarea></label>
      <button type="button" class="btn primary" id="saveC">Guardar</button></form></div>
    <div>
      <div class="card"><h2>Firma</h2><p class="muted">Imagen de tu firma (PNG con fondo transparente o blanco). Se inserta en todas las fichas.</p>
        ${firma ? `<img src="${firma}" style="max-height:80px;border:1px dashed var(--line2);padding:6px;border-radius:8px;background:#fff">` : '<p class="muted"><i>Sin firma cargada</i></p>'}
        <div class="toolbar" style="margin-top:10px"><input type="file" id="fFirma" accept="image/*"><button class="btn" id="upFirma">Subir firma</button></div></div>
      ${DB.mode === 'supabase' ? `<div class="card" style="margin-top:16px"><h2>Iniciar sesión con RUT</h2><p class="muted">Vincula tu RUT a tu cuenta (${esc(DB.user && DB.user.email || '')}) para entrar con RUT y tu misma contraseña.</p>
        <div id="rutInfo" class="muted" style="margin-bottom:8px">Cargando…</div>
        <div class="toolbar"><input id="rutIn" placeholder="12.345.678-9"><button class="btn" id="rutSave">Vincular RUT</button><button class="btn" id="rutDel" style="display:none">Quitar</button></div></div>` : ''}
      <div class="card" style="margin-top:16px"><h2>Logo de la ficha</h2><p class="muted">Logo que va arriba a la derecha de la ficha.</p>
        <img src="${logo}" style="max-height:60px">${DB.cfg('logo') ? '' : '<p class="muted" style="font-size:12px"><i>Logo predeterminado (el de tus fichas originales). Sube otro solo si quieres cambiarlo.</i></p>'}
        <div class="toolbar" style="margin-top:10px"><input type="file" id="fLogo" accept="image/*"><button class="btn" id="upLogo">Subir logo</button></div></div>
      <div class="card" style="margin-top:16px"><h2>Lugares</h2><div class="tbl-wrap"><table class="tbl"><thead><tr><th>Código</th><th>Nombre completo</th><th class="num">Activos</th></tr></thead><tbody>
        ${lugaresOrden().map(l => `<tr><td class="nm">${esc(l.codigo)}</td><td><input data-lug="${esc(l.codigo)}" value="${esc(l.nombre || '')}" style="width:100%;padding:5px 8px;border:1px solid var(--line2);border-radius:6px"></td><td class="num">${DB.t.activos.filter(a => a.lugar === l.codigo).length}</td></tr>`).join('')}
        </tbody></table></div><div class="toolbar" style="margin-top:10px"><input id="newLug" placeholder="Nuevo código (ej: BODEGA)"><button class="btn" id="addLug">Agregar lugar</button><span class="sp"></span><button class="btn primary" id="saveLug">Guardar nombres</button></div></div>
    </div>
  </div>
  <div class="card" style="margin-top:16px"><h2>Importar fotos</h2><p class="muted">Sube de una vez todas las fotos de tu carpeta Mantencion (carpetas "1.- Fotos" de cada activo). Se comprimen solas.</p><button class="btn primary" id="impFotos">Importar fotos desde carpeta…</button></div>
  <div class="card" style="margin-top:16px"><h2>Datos</h2>
    <p>Modo actual: <b>${DB.mode === 'local' ? 'Local (datos guardados solo en este navegador)' : 'Supabase (datos en la nube)'}</b></p>
    <div class="toolbar"><button class="btn" id="bk">Descargar respaldo (JSON)</button>
    ${DB.mode === 'local' ? '<label class="btn">Restaurar respaldo<input type="file" id="rs" accept=".json" hidden></label><button class="btn danger" id="reset">Volver a los datos iniciales</button>' : ''}</div></div>`;
  $('#saveC').onclick = () => guard(async () => { const fd = new FormData($('#fc')); for (const [k, v] of fd.entries()) await DB.setCfg(k, v); toast('Configuración guardada'); });
  rutCard();
  const upImg = (inp, key) => guard(async () => { const file = $(inp).files[0]; if (!file) return toast('Elige una imagen', 'error'); const old = DB.cfg(key); const p = await DB.uploadFile(file, 'config'); await DB.setCfg(key, p); if (old) await DB.removeFile(old); toast('Imagen guardada'); routes.config(); });
  $('#upFirma').onclick = () => upImg('#fFirma', 'firma'); $('#upLogo').onclick = () => upImg('#fLogo', 'logo');
  $('#saveLug').onclick = () => guard(async () => { for (const i of $$('[data-lug]')) await DB.update('lugares', i.dataset.lug, { nombre: i.value.trim() || null }); toast('Lugares guardados'); });
  $('#addLug').onclick = () => guard(async () => { const c = $('#newLug').value.trim().toUpperCase(); if (!c) return; if (DB.t.lugares.some(l => l.codigo === c)) return toast('Ese lugar ya existe', 'error'); await DB.insert('lugares', { codigo: c, nombre: null, orden: 100 }); routes.config(); });
  $('#impFotos').onclick = () => importarFotos();
  $('#bk').onclick = () => { const b = new Blob([JSON.stringify(DB.t)], { type: 'application/json' }); const a = document.createElement('a'); a.href = URL.createObjectURL(b); a.download = `respaldo_plan_mantencion_${todayISO()}.json`; a.click(); };
  if ($('#rs')) $('#rs').onchange = ev => guard(async () => { const t = JSON.parse(await ev.target.files[0].text()); if (!t.activos) throw new Error('Archivo no válido'); DB.t = t; DB.saveLocal(); reindex(); toast('Respaldo restaurado'); go('#/panel'); });
  if ($('#reset')) $('#reset').onclick = () => guard(async () => { if (!confirm('Se borrarán todos los cambios hechos en este navegador y se cargarán los datos iniciales. ¿Continuar?')) return; await DB.resetLocal(); reindex(); toast('Datos iniciales cargados'); go('#/panel'); });
};

// =====================================================================
// BÚSQUEDA GLOBAL
// =====================================================================
const gs = $('#gsearch'), gr = $('#gresults');
gs.addEventListener('input', () => {
  const q = norm(gs.value.trim()); if (q.length < 2) { gr.classList.add('hidden'); return; }
  const as = DB.t.activos.filter(a => norm(`${a.nombre} ${a.id} ${a.codigo_peoplesoft}`).includes(q)).slice(0, 6);
  const es = DB.t.equipos.filter(e => norm(`${e.id} ${e.serie} ${e.marca} ${e.modelo} ${e.codigo_inventario}`).includes(q)).slice(0, 8);
  gr.innerHTML = (as.map(a => `<a href="#/activo/${esc(a.id)}"><b>${esc(a.nombre)}</b><br><small>Activo ${esc(a.id)} · ${esc(a.lugar || '')}</small></a>`).join('') +
    es.map(e => `<a href="#/equipo/${esc(e.id)}"><b>${esc((IX.activo[e.activo_id] || {}).nombre)}</b> <span class="mono">${esc(e.id)}</span><br><small>${esc([e.marca, e.modelo, e.serie && 'S/N ' + e.serie].filter(Boolean).join(' · ') || 'Equipo')}</small></a>`).join('')) || '<div class="empty">Sin resultados</div>';
  gr.classList.remove('hidden');
});
gr.addEventListener('click', () => { gr.classList.add('hidden'); gs.value = ''; });
document.addEventListener('click', e => { if (!e.target.closest('.search')) gr.classList.add('hidden'); });
$('#menuBtn').onclick = () => $('.side').classList.toggle('open');

// =====================================================================
// INICIO
// =====================================================================
async function start() {
  $('#brandName').textContent = C.NOMBRE_SISTEMA || 'Plan de Mantención';
  $('#brandSub').textContent = C.SUBTITULO || '';
  try {
    await DB.init();
    $('#modeBadge').textContent = DB.mode === 'local' ? '● Modo local (prueba)' : '● Conectado a Supabase';
    if (DB.mode === 'supabase' && !DB.user) {
      $('#login').classList.remove('hidden');
      const ui = $('#loginForm [name=email]'); ui.onblur = () => { if (ui.value && !ui.value.includes('@')) ui.value = fmtRut(ui.value); };
      $('#loginForm').onsubmit = async ev => {
        ev.preventDefault(); $('#loginErr').textContent = '';
        try { const fd = new FormData(ev.target); await DB.login(fd.get('email'), fd.get('password')); $('#login').classList.add('hidden'); await boot(); }
        catch (e) { $('#loginErr').textContent = e.code === 'rut' ? 'El RUT no es válido (revisa el dígito verificador)' : e.code === 'rut_nv' ? 'Ese RUT no está vinculado: entra con tu correo y vincúlalo en Configuración' : 'RUT/correo o contraseña incorrectos'; }
      };
      return;
    }
    await boot();
  } catch (e) {
    console.error(e);
    view().innerHTML = `<div class="card"><h2>No se pudieron cargar los datos</h2><p>${esc(e.message)}</p><p class="muted">Si abriste el archivo directamente (file://), súbelo a GitHub Pages o ábrelo con un servidor local.</p></div>`;
  }
}
async function boot() {
  if (DB.mode === 'supabase') { $('#btnLogout').classList.remove('hidden'); $('#btnLogout').onclick = async () => { await DB.logout(); location.reload(); }; }
  view().innerHTML = '<div class="empty">Cargando datos…</div>';
  await DB.loadAll();
  if (DB.mode === 'supabase' && (!DB.t.activos.length || !DB.t.mantenciones.length)) { await cargaInicial(); return; }
  reindex();
  render();
}
// Primera vez con Supabase: la base está vacía, se cargan los datos de las fichas
async function cargaInicial() {
  view().innerHTML = `<div class="card" style="max-width:620px"><h2>Base de datos vacía</h2>
    <p>Es la primera vez que entras con Supabase. Voy a cargar los activos, equipos y el historial de mantenciones que salieron de tus fichas Word. Toma menos de un minuto.</p>
    <button class="btn primary" id="seedGo">Cargar datos iniciales</button>
    <div class="prog" style="margin-top:14px"><div class="prog-bar"><span id="spb"></span></div><div id="spt" class="muted" style="margin-top:6px"></div></div></div>`;
  $('#seedGo').onclick = () => guard(async () => {
    $('#seedGo').disabled = true;
    await DB.seedSupabase((d, t, tbl) => { $('#spb').style.width = (d / t * 100).toFixed(1) + '%'; $('#spt').textContent = `Cargando ${tbl}: ${d} de ${t}`; });
    toast('Datos cargados');
    await DB.loadAll(); reindex(); go('#/panel'); render();
  });
}
start();

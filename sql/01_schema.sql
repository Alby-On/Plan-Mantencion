-- =====================================================================
-- Sistema Plan de Mantención · Esquema Supabase (PostgreSQL)
-- Ejecutar en: Supabase > SQL Editor (proyecto nuevo recomendado)
-- =====================================================================

-- Lugares (pañol, laboratorios, talleres, patio)
create table if not exists lugares (
  codigo      text primary key,            -- ej: PAÑOL, LEE, TIC
  nombre      text,                        -- nombre completo
  orden       int default 100
);

-- Activos: lo que declara el estándar de carrera (nivel plan/inventario)
create table if not exists activos (
  id                text primary key,      -- A-001
  nombre            text not null,
  especificacion    text,
  codigo_peoplesoft text,
  lugar             text references lugares(codigo) on update cascade,
  carrera_ar        boolean default false, -- Automatización y Robótica
  carrera_en        boolean default false, -- Energía
  carrera_me        boolean default false, -- Mecatrónica
  asignaturas       text,
  frecuencia        text default 'Anual' check (frecuencia in ('Mensual','Semestral','Anual')),
  prioridad         text check (prioridad in ('A','B','C')),
  calibracion       boolean default false,
  frecuencia_calib  text default 'Anual' check (frecuencia_calib in ('Semestral','Anual','Bienal')),
  instructivo       text,
  cantidad_estandar int,
  cantidad_necesaria int,
  valor_unitario_uf numeric,
  sin_recepcion     boolean default false,
  observaciones     text,
  creado            timestamptz default now()
);

-- Equipos: cada unidad física (nivel ficha Word)
create table if not exists equipos (
  id                text primary key,      -- A-001-01
  activo_id         text not null references activos(id) on update cascade on delete cascade,
  marca             text,
  modelo            text,
  serie             text,
  codigo_inventario text,                  -- PeopleSoft u otro, opcional
  codigo_proyecto   text,
  fecha_llegada     date,
  lugar             text references lugares(codigo) on update cascade,
  estado            text default 'Bueno' check (estado in ('Bueno','Reparable','Malo','Dado de baja')),
  observaciones     text,
  creado            timestamptz default now()
);
create index if not exists equipos_activo_idx on equipos(activo_id);

-- Mantenciones y calibraciones (historial)
create table if not exists mantenciones (
  id            bigint generated always as identity primary key,
  activo_id     text not null references activos(id) on update cascade on delete cascade,
  equipo_id     text references equipos(id) on update cascade on delete cascade, -- null = registrada a nivel activo
  fecha         date not null,
  tipo          text not null check (tipo in ('Preventiva','Correctiva','Calibración')),
  descripcion   text,
  realizada_por text,
  empresa       text default 'INTERNO',
  orden_compra  text,
  costo         numeric,
  certificado_path text,                   -- archivo en Storage
  creado        timestamptz default now()
);
create index if not exists mant_activo_idx on mantenciones(activo_id);
create index if not exists mant_equipo_idx on mantenciones(equipo_id);

-- Archivos (fotos, datasheets, manuales, certificados) por activo o equipo
create table if not exists archivos (
  id         bigint generated always as identity primary key,
  activo_id  text references activos(id) on delete cascade,
  equipo_id  text references equipos(id) on delete cascade,
  tipo       text default 'Otro',          -- Foto, Datasheet, Manual, Certificado, Otro
  nombre     text not null,
  path       text not null,                -- ruta en el bucket "archivos"
  creado     timestamptz default now()
);

-- Configuración (firma, responsable, textos de la ficha)
create table if not exists config (
  clave text primary key,
  valor text
);

-- ---------------------------------------------------------------------
-- Seguridad: solo usuarios con sesión iniciada pueden leer y escribir
-- (crea los usuarios en Authentication > Users)
-- ---------------------------------------------------------------------
alter table lugares      enable row level security;
alter table activos      enable row level security;
alter table equipos      enable row level security;
alter table mantenciones enable row level security;
alter table archivos     enable row level security;
alter table config       enable row level security;

do $$
declare t text;
begin
  foreach t in array array['lugares','activos','equipos','mantenciones','archivos','config'] loop
    execute format('drop policy if exists "auth_all_%1$s" on %1$I', t);
    execute format('create policy "auth_all_%1$s" on %1$I for all to authenticated using (true) with check (true)', t);
  end loop;
end $$;

-- Bucket privado para archivos
insert into storage.buckets (id, name, public) values ('archivos','archivos', false)
on conflict (id) do nothing;
drop policy if exists "auth_archivos_rw" on storage.objects;
create policy "auth_archivos_rw" on storage.objects for all to authenticated
  using (bucket_id = 'archivos') with check (bucket_id = 'archivos');

# Plan de Mantención · Área Energía y Automatización

Sistema web para centralizar el plan de mantención, el inventario de activos y las fichas de registro de cada equipo.

- **Activo**: lo que declara el estándar de carrera (nivel plan e inventario).
- **Equipo**: cada unidad física bajo un activo (nivel ficha Word).
- **Mantención**: preventiva, correctiva o calibración. Se registra a uno, a varios o a todos los equipos de un activo.

## Qué hace

| Sección | Para qué |
|---|---|
| Panel | Vencidas, por vencer, al día, calibraciones y cumplimiento por lugar (calculado con la fecha de hoy) |
| Plan de mantención | Un registro por activo con última/próxima fecha, días y semáforo. Botón "Registrar" en cada fila |
| Inventario | Cantidad de equipos por activo, general y por lugar (pañol, laboratorios, talleres, patio) |
| Equipos | Todas las unidades; busca por serie, marca, modelo o código |
| Fichas e informes | Fichas por equipo en el formato de la institución con tu firma (imprimir / PDF) y exportación a Excel |
| Configuración | Firma, logo, responsable, nombres de lugares, texto del checklist, respaldo |

## Estructura

```
index.html        aplicación
css/app.css       estilos (incluye formato de impresión de la ficha)
js/config.js      ← aquí se pegan los datos de Supabase
js/db.js          capa de datos (Supabase o modo local)
js/app.js         pantallas y lógica
data/seed.json    datos iniciales (modo local)
sql/01_schema.sql tablas, seguridad y bucket de archivos
sql/02_datos.sql  datos iniciales desde tus Excel
```

## Probar ya (modo local)

Con `js/config.js` vacío, la app funciona con los datos guardados en el navegador. Sirve para probar, pero cada navegador tiene su propia copia.

1. Sube la carpeta a un repositorio de GitHub.
2. Settings → Pages → Branch `main` / carpeta raíz → Save.
3. Abre la dirección que entrega GitHub Pages.

> No funciona abriendo `index.html` con doble clic (file://). Debe estar publicado o servido con `python -m http.server`.

## Pasar a Supabase (datos compartidos y archivos)

1. Crea un proyecto nuevo en Supabase (recomendado: separado del Sistema Pañol).
2. SQL Editor → pega y ejecuta `sql/01_schema.sql`.
3. SQL Editor → pega y ejecuta `sql/02_datos.sql`.
4. Authentication → Users → **Add user** con tu correo y contraseña (y los de quien deba usarlo).
5. Project Settings → API → copia **Project URL** y **anon public key** en `js/config.js`.
6. Sube el cambio a GitHub. La app pedirá iniciar sesión.

Solo los usuarios con sesión pueden leer y escribir. Fotos, datasheets, certificados y la firma quedan en el bucket privado `archivos`.

## Importar fotos masivamente

Configuración → **Importar fotos desde carpeta…** (o el botón en Equipos). Eliges la carpeta `Mantencion` y la web:
- toma las carpetas `1.- Fotos` de cada activo (Sala / Activo / 1.- Fotos);
- comprime cada foto a 1600 px en JPG antes de subirla;
- la asigna a un equipo si el nombre del archivo trae su código de inventario, o si está en una subcarpeta con su marca o modelo; si no, queda como foto del activo;
- se puede volver a ejecutar: salta lo que ya subió.

Cada foto se puede mover a otro equipo desde su vista ampliada.

## Notas

- La próxima mantención = última mantención (preventiva o correctiva) + frecuencia del activo. Las calibraciones se controlan aparte con su propia frecuencia.
- "Equipos al día" cuenta cuántas unidades del activo tienen su mantención vigente.
- Los datos iniciales se cargaron tal como venían en los Excel. Todo es editable desde la app.

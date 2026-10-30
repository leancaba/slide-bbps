# Slideshow BBPS

Slideshow de imágenes a pantalla completa con logo fijo arriba, flechas, deslizar para cambiar y pinch-to-zoom (al soltar vuelve al tamaño original). Panel de carga en `/admin`, sin contraseña.

## Archivos
- `index.html` → el slideshow
- `admin/index.html` → panel (subir, ordenar arrastrando, borrar, delay)
- `config.js` → datos de Supabase
- `logo.png` → logo (reemplazalo si cambia, mismo nombre)
- `supabase.sql` → crea la tabla y el bucket

## Puesta en marcha
1. En Supabase (podés usar el mismo proyecto de acciones-bbps), abrí **SQL Editor**, pegá `supabase.sql` y dale **Run**.
2. En **Project Settings → API** copiá la *Project URL* y la *anon public key* y pegalas en `config.js`.
3. Subí la carpeta a un repo nuevo de GitHub e importalo en Vercel (sin build, sitio estático).
4. Entrá a `tu-dominio.vercel.app/admin`, cargá las imágenes y tocá **GUARDAR**.

## Notas
- Las imágenes de más de 1,5 MB se comprimen solas en el navegador antes de subirse.
- El slideshow busca cambios cada 60 segundos, así que una pantalla que queda prendida se actualiza sola.
- Al quitar una imagen y guardar, también se borra del storage.
- Como el panel no tiene contraseña, cualquiera que conozca la URL `/admin` puede editar. Para uso interno alcanza; no la compartas públicamente.

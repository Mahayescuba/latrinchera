# Cómo rescatar el contenido — guía paso a paso

El hosting de `desdetutrinchera.com` ya no existe y nunca hubo copia de seguridad de Jetpack,
así que el contenido se recupera desde la **Wayback Machine** (archive.org), que guardó copias
públicas del blog entre ~2017 y 2022.

Estos primeros pasos se corren **en tu computadora** (con internet), no en Claude, porque el
entorno de Claude tiene bloqueado el acceso a archive.org.

---

## Paso 1 — Comprobar que el contenido existe (30 segundos)

Abre en tu navegador:

    https://web.archive.org/web/2020*/desdetutrinchera.com*

Si ves un calendario con años/puntos marcados → tu contenido está archivado. ✅

## Paso 2 — Instalar la herramienta (una sola vez)

Necesitas Ruby (viene por defecto en Mac; en Windows instala https://rubyinstaller.org/).
Luego:

    gem install wayback_machine_downloader

## Paso 3 — Descargar todo

    bash herramientas/rescatar_trinchera.sh

Esto crea una carpeta `rescate_trinchera/` con:
- `inventario_urls.txt` — lista de todo lo que existió en el blog
- `sitio_reconstruido/` — el blog completo rescatado (HTML + imágenes)
- `feed_rss_archivado.xml` — los posts recientes, importables directo a WordPress

## Paso 4 — Subir el material a este repositorio

Copia lo rescatado a la carpeta `rescate/` y súbelo:

    cp -r rescate_trinchera/sitio_reconstruido/*   rescate/html/
    cp rescate_trinchera/feed_rss_archivado.xml    rescate/feed_rss.xml
    git add rescate/ && git commit -m "Material crudo rescatado de la Wayback" && git push

*(O simplemente arrastra los archivos en la web de GitHub, o pégame el contenido en el chat.)*

## Paso 5 — Claude organiza y republica

Una vez el material crudo está en `rescate/`, Claude:
1. Limpia el HTML y extrae cada artículo (título, fecha, autor, cuerpo).
2. Lo convierte a Markdown ordenado en `posts/`.
3. Guarda las imágenes en `imagenes/`.
4. Republica cada entrada en un sitio de WordPress.com respetando fechas y formato.

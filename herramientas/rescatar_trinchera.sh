#!/usr/bin/env bash
# ============================================================================
#  Kit de rescate: desdetutrinchera.com  (desde la Wayback Machine)
#  Ejecutar en una máquina CON acceso a internet (no en el sandbox de Claude).
# ============================================================================
set -euo pipefail

SITIO="desdetutrinchera.com"
OUT="./rescate_trinchera"
mkdir -p "$OUT"
cd "$OUT"

echo "==> 1) Inventario: todas las URLs archivadas de $SITIO"
# La API CDX de la Wayback lista cada página que alguna vez fue capturada.
curl -s "http://web.archive.org/cdx/search/cdx?url=${SITIO}*&output=text&fl=original,timestamp,statuscode&collapse=urlkey&filter=statuscode:200" \
  | tee inventario_urls.txt | wc -l | xargs echo "    Páginas únicas archivadas:"

echo "==> 2) Descarga completa del sitio (todas las capturas, versión más completa)"
# Opción A (recomendada): gem de Ruby, hecha para rescatar sitios muertos.
#   Instálala una vez:  gem install wayback_machine_downloader
if command -v wayback_machine_downloader >/dev/null 2>&1; then
  wayback_machine_downloader "https://www.${SITIO}" --all-timestamps -d ./sitio_reconstruido
else
  echo "    [!] Instala primero:  gem install wayback_machine_downloader"
  echo "    Alternativa sin gem: descargando el HTML original de cada post con curl..."
  mkdir -p paginas_html
  i=0
  while IFS=' ' read -r original timestamp status; do
    [ -z "${original:-}" ] && continue
    i=$((i+1))
    # El sufijo id_ devuelve el contenido ORIGINAL sin la barra de la Wayback.
    curl -s "http://web.archive.org/web/${timestamp}id_/${original}" \
      -o "paginas_html/$(printf '%04d' "$i")_${timestamp}.html" || true
    echo "    [$i] ${timestamp}  ${original}"
  done < inventario_urls.txt
fi

echo "==> 3) (Opcional) Rescatar también el feed RSS archivado -> importable a WordPress"
curl -s "http://web.archive.org/web/2id_/https://www.${SITIO}/feed/" -o feed_rss_archivado.xml || true

echo
echo "==> LISTO. Revisa la carpeta:  $(pwd)"
echo "    - inventario_urls.txt      -> lista de todo lo que existió"
echo "    - sitio_reconstruido/      -> el sitio completo rescatado (si usaste el gem)"
echo "    - paginas_html/            -> HTML de cada página (alternativa curl)"
echo "    - feed_rss_archivado.xml   -> posts recientes, importables directo a WordPress"

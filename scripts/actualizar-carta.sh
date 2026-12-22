#!/usr/bin/env bash
# Uso: scripts/actualizar-carta.sh ruta/al/nuevo_menu.pdf
# Comprime el PDF y genera las imágenes de cada página que muestra menu.html en celulares.
set -euo pipefail
cd "$(dirname "$0")/.."
ORIG="${1:?Indica la ruta del PDF nuevo}"
DEST=public/carta/Menu_Carta_Charlaitos_Sabora.pdf
TMP=$(mktemp --suffix=.pdf)

gs -q -dNOPAUSE -dBATCH -dSAFER -sDEVICE=pdfwrite -dCompatibilityLevel=1.5 -dDetectDuplicateImages=true \
  -dDownsampleColorImages=true -dColorImageResolution=200 -dColorImageDownsampleThreshold=1.2 \
  -dAutoFilterColorImages=false -dColorImageFilter=/DCTEncode -dJPEGQ=85 -dPassThroughJPEGImages=true \
  -sOutputFile="$TMP" "$ORIG"
mv "$TMP" "$DEST"

rm -f public/carta/paginas/pagina-*.jpg
mkdir -p public/carta/paginas
pdftoppm -r 150 -jpeg -jpegopt quality=82,progressive=y,optimize=y "$DEST" public/carta/paginas/pagina

PAGINAS=$(ls public/carta/paginas/pagina-*.jpg | wc -l)
echo "PDF: $(du -h "$DEST" | cut -f1)  |  Páginas generadas: $PAGINAS"
echo "Si el número de páginas cambió, ajusta las etiquetas <img> en public/menu.html."

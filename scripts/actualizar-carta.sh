#!/usr/bin/env bash
# Uso: scripts/actualizar-carta.sh ruta/al/nuevo_menu.pdf
# Comprime el PDF nuevo y lo deja donde lo sirve el QR.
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
chmod 644 "$DEST"

echo "Listo: $DEST ($(du -h "$DEST" | cut -f1))"
echo "Ahora haz commit y push; Vercel lo publica y el QR muestra la carta nueva."

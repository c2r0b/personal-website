#!/usr/bin/env bash
# Renders cv/cv.html to site/Lorenzo-Ganni-CV.pdf with headless Chrome.
# Usage: cv/build.sh   (edit cv/cv.html, run, commit both files)
set -euo pipefail
cd "$(dirname "$0")"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
OUT="../site/Lorenzo-Ganni-CV.pdf"
"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer \
  --allow-file-access-from-files --run-all-compositor-stages-before-draw \
  --virtual-time-budget=8000 --export-tagged-pdf --generate-pdf-document-outline \
  --print-to-pdf="$OUT" "file://$PWD/cv.html" 2>/dev/null
ls -l "$OUT"

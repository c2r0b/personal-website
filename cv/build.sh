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
# Optional: stamp the Author field (needs `pip install pymupdf`; skipped otherwise).
python3 -W ignore - "$OUT" <<'PY' 2>/dev/null || echo "(pymupdf not found: Author metadata not set)"
import sys, pymupdf
f = sys.argv[1]; d = pymupdf.open(f)
m = d.metadata; m["author"] = "Lorenzo Ganni"; d.set_metadata(m)
d.saveIncr()
PY

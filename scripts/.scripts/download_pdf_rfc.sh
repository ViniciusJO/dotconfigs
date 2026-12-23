#!/usr/bin/env sh

chromium --headless --no-pdf-header-footer \
  --generate-pdf-document-outline \
  --print-to-pdf="rfc$1.pdf" \
  "https://www.rfc-editor.org/rfc/rfc$1.html"

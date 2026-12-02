#!/usr/bin/env bash
# frontend-platform resuelve es-MX -> es -> en. Atlas solo trae es_419,
# así que se copia como es.json para que cualquier es-* caiga en español.
set -euo pipefail
find translations -path '*/src/i18n/messages/es_419.json' -print0 |
  while IFS= read -r -d '' f; do cp "$f" "$(dirname "$f")/es.json"; done

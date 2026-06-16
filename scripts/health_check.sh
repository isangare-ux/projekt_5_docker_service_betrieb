#!/usr/bin/env bash
set -euo pipefail

URL="${1:-http://localhost:8080}"

if curl --fail --silent --show-error "$URL" > /dev/null; then
  echo "OK: $URL ist erreichbar."
else
  echo "FEHLER: $URL ist nicht erreichbar." >&2
  exit 1
fi

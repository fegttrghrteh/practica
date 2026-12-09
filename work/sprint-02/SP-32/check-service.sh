#!/usr/bin/env bash
set -euo pipefail
if [ "$#" -ne 1 ]; then echo "Usage: $0 <URL>" >&2; exit 2; fi
URL="$1"
CODE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL" || true)
if [ "$CODE" = "200" ]; then echo "OK: HTTP 200 for $URL"; exit 0
else echo "ERROR: HTTP $CODE for $URL" >&2; exit 1; fi

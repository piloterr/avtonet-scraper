#!/usr/bin/env bash
# Avto.net Search API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/avtonet/search" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=BMW

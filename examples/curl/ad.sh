#!/usr/bin/env bash
# Riyasewana Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/riyasewana/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://riyasewana.com/buy/suzuki-every-sale-veyangoda-12880239

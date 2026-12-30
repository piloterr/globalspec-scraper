#!/usr/bin/env bash
# GlobalSpec Suppliers API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./suppliers.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/globalspec/suppliers" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=95

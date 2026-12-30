#!/usr/bin/env bash
# GlobalSpec Supplier API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./supplier.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/globalspec/supplier" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=AsahiAmerica

#!/usr/bin/env bash
# Trucking Insurance Leads - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~trucking-insurance-leads"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Texas fleets of 5 or more trucks renewing in 30 to 60 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "leadType": "renewals",
    "renewalFromDays": 30,
    "renewalWithinDays": 60,
    "states": [
      "TX"
    ],
    "minPowerUnits": 5,
    "maxResults": 500
  }'

# 2. Carriers that lost coverage in the last 14 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "leadType": "cancellations",
    "cancelledWithinDays": 14,
    "maxResults": 200
  }'

# 3. Hazmat carriers renewing soon (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "hazmatOnly": true,
    "renewalWithinDays": 60,
    "maxResults": 200
  }'

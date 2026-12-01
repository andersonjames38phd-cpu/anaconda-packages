#!/usr/bin/env bash
# Anaconda Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~anaconda-packages"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Genome tools on bioconda (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [
      "genome"
    ],
    "channels": [
      "bioconda"
    ],
    "maxResults": 100
  }'

# 2. Exact packages (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "packageNames": [
      "numpy",
      "pandas",
      "scipy"
    ]
  }'

# 3. Polars packages on conda-forge (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [
      "polars"
    ],
    "channels": [
      "conda-forge"
    ]
  }'

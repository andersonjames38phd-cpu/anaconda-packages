# Anaconda Scraper: conda-forge Packages, Downloads and Platforms

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/anaconda-packages)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.0005%20per%20package-brightgreen)](#pricing)

**Export conda packages from Anaconda.org with channel, latest version, total downloads, license, platforms, version count, dependencies, created and last updated dates, home page, repository and docs.** Search conda-forge, bioconda, the anaconda channel, pytorch, nvidia or any public channel, or look up names. No API key.

conda-forge lists 35,283 packages. polars alone has 15 million downloads there.

**Try it now →** [apify.com/Turboextract/anaconda-packages](https://apify.com/Turboextract/anaconda-packages)

---

## Why this exists

- Anaconda.org search returns 100 results across every channel, in alphabetical order.
- Downloads, platforms and dates sit on one package page at a time.
- conda-forge alone has more than 35,000 packages.
- Data teams need conda package metadata and downloads in one sheet.

---

## Who this is for

- **Data scientists** comparing conda packages before they pick one
- **Bioinformatics teams** tracking bioconda tools
- **Platform and MLOps teams** checking platforms, licenses and dependencies
- **Package maintainers** tracking downloads of their conda builds
- **Researchers** studying the scientific Python ecosystem

---

## What you get

```json
{
  "name": "polars",
  "channel": "conda-forge",
  "latestVersion": "2.2.0",
  "summary": "Dataframes powered by a multithreaded, vectorized query engine, written in Rust",
  "totalDownloads": 15003705,
  "license": "MIT",
  "platforms": ["linux-64", "linux-aarch64", "linux-ppc64le", "osx-64", "osx-arm64", "win-64"],
  "versionCount": 196,
  "dependencies": ["polars-runtime-32", "python"],
  "created": "2022-06-07",
  "lastUpdated": "2026-11-27",
  "repository": "https://github.com/pola-rs/polars",
  "installCommand": "conda install -c conda-forge polars",
  "url": "https://anaconda.org/conda-forge/polars"
}
```

The sample is shortened. Rows also include the description, home page and docs link.

---

## How it works

```mermaid
flowchart LR
    A[Search or names] --> B[Channel package index]
    B --> C[Matching packages]
    C --> D[Anaconda.org package API]
    D --> E[Rows]
```

---

## Quick start

1. Click **Try for free**.
2. Add **Search** words, like `pytorch`, or **Package names**, like `bioconda/samtools`.
3. Pick **Channels**, like `conda-forge` or `bioconda`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~anaconda-packages/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"searchQueries": ["genome"], "channels": ["bioconda"], "maxResults": 100}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/anaconda-packages").call(run_input={"packageNames": ["numpy", "pandas", "scipy"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["name"], row["latestVersion"], row["totalDownloads"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `searchQueries` | polars | Words in package names or summaries |
| `packageNames` | – | Exact names, or channel/name |
| `channels` | conda-forge | Any public channel |
| `includeDetails` | true | Downloads, versions, dates and dependencies |
| `minDownloads` | 0 | Skip packages with fewer total downloads |
| `updatedWithinDays` | 0 | Only packages updated in the last N days |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.0005 per package delivered.** 1,000 packages cost $0.50.

| Option | 1,000 packages |
|---|---|
| **Anaconda Scraper** | **$0.50** |
| Writing your own scripts | hours |
| Copying from anaconda.org by hand | days |

---

## Common use cases

- **Package choice**: downloads and platforms for every package on a topic
- **Platform checks**: which packages ship for osx-arm64 or linux-aarch64
- **Bioinformatics tracking**: bioconda tools with downloads and update dates
- **License audits**: licenses and repositories across a channel
- **Datasets**: conda ecosystem metadata for research or AI

---

## Tips for best results

- Exact name matches come first in search, then names that contain your words, then summary matches.
- Turn off **Include downloads and dates** for a fast list straight from the channel index.
- Large packages like polars have thousands of builds, so they take a few seconds each.

---

## Pairs well with

- [PyPI Scraper](https://apify.com/Turboextract/pypi-packages): Python packages with downloads
- [CRAN Scraper](https://apify.com/Turboextract/cran-packages): R packages with downloads
- [Hugging Face Models](https://apify.com/Turboextract/huggingface-models): AI models with downloads and likes

---

## FAQ

**Do I need a key?** No. The actor uses the public channel index files and the public Anaconda.org API.

**Are the download counts all time?** Yes. Anaconda.org counts every download of every build since the package was created.

**Does it support private channels?** No. It reads public channels only.

**Does it include maintainer emails?** No. Rows never include email addresses.

**How fresh is the data?** Live. The channel index and package pages update within minutes of a new build.

---

## SEO keywords

Anaconda scraper, conda-forge package list, conda package downloads, Anaconda.org API export, bioconda package search, conda package metadata, conda channel dataset, conda install statistics

---

## Support

- Actor page: https://apify.com/Turboextract/anaconda-packages
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.

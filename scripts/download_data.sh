#!/usr/bin/env bash
# Downloads the public data this project depends on. Run from the repo root:
#   bash scripts/download_data.sh
set -euo pipefail
cd "$(dirname "$0")/.."

mkdir -p data emission_factors

echo "Downloading NYC Local Law 84 benchmarking disclosure (NYC Open Data, dataset 5zyy-y8am)..."
curl -L --fail -o "data/NYC_Building_Energy_and_Water_Data_Disclosure_for_Local_Law_84_2023_to_Present_(Data_for_Calendar_Year_2022-Present)_20261213.csv" \
  "https://data.cityofnewyork.us/api/views/5zyy-y8am/rows.csv?accessType=DOWNLOAD"

echo "Downloading Cornerstone Emission Factors Hub 2026 (Zenodo 10.5281/zenodo.20403776)..."
curl -L --fail -o "emission_factors/EmissionFactorsHub_2026_machine.xlsx" \
  "https://zenodo.org/records/20403776/files/Emission%20Factors%20Hub_2026_machine.xlsx?download=1"

echo "Downloading Cornerstone eGRID2024 re-release (Zenodo 10.5281/zenodo.18968658)..."
curl -L --fail -o "emission_factors/egrid2024_data_metric.xlsx" \
  "https://zenodo.org/records/18968658/files/egrid2024_data_metric.xlsx?download=1"

echo "Downloading Cornerstone EEIO v1-2026 spend-based factors (Zenodo 10.5281/zenodo.24951731)..."
curl -L --fail -o "emission_factors/Cornerstone_EEIO_v1-2026_Spend-based_GHG_Emission_Factors.xlsx" \
  "https://zenodo.org/records/24951731/files/Cornerstone_EEIO_v1-2026_Spend-based_GHG_Emission_Factors.xlsx?download=1"

echo "Done. See methods_note.md for what each file is used for."

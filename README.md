# Carbon footprint inventory — a NYC building portfolio

A Scope 1 / 2 / 3 greenhouse gas inventory for a real NYC real-estate portfolio (**The LeFrak Organization**, 44 buildings), built entirely from public data: NYC's Local Law 84 (LL84) building benchmarking disclosure and free, EPA-methodology emission factors.

**Question:** What are this portfolio's Scope 1 and 2 emissions, and where are the biggest opportunities to cut them?

## Results

| Metric | t CO2e / year |
|---|---|
| Scope 1 — on-site fuel combustion | 32,551 |
| Scope 2 — purchased electricity/steam (location-based) | 26,395 |
| Scope 2 — market-based scenario (see notebook §5) | 26,395 (identical — no green power purchased) |
| Scope 3 — purchased goods & services (hypothetical ledger, see notebook §6) | 716 |
| **Scope 1 + 2 total** | **58,946** |

Independently calculating Scope 1 and Scope 2 from raw fuel/electricity data and comparing against the numbers NYC itself already reports for these buildings (via ENERGY STAR Portfolio Manager) lands within **0.6%** (Scope 1) and **2.1%** (Scope 2) — a strong sanity check on the method.

**Where the cuts are:** 8 of 44 buildings still burn the highest-carbon heating oil (Fuel Oil #4 / #5 & 6) — the clearest retrofit targets. Zero buildings purchase green power/RECs — the cheapest, no-construction lever available.

## Repository structure

```
.
├── carbon_inventory.ipynb   # the full calculation pipeline, step by step
├── methods_note.md          # boundaries, scope definitions, every assumption made
├── requirements.txt
├── scripts/
│   └── download_data.sh     # re-downloads all source data used below
├── data/                    # LL84 CSV lives here (gitignored — run the script above)
└── emission_factors/        # emission factor spreadsheets (gitignored except the small machine-readable Hub file)
```

## Data sources (all free and public)

| Source | Role |
|---|---|
| [NYC Local Law 84 benchmarking disclosure](https://data.cityofnewyork.us/d/5zyy-y8am) | Building-level fuel/electricity use, floor area, and NYC's own calculated emissions |
| [Cornerstone Emission Factors Hub 2026](https://zenodo.org/records/20403776) | Scope 1 stationary-combustion factors, steam/heat factor, GWPs — a free re-release methodologically identical to the EPA GHG Emission Factors Hub |
| [Cornerstone eGRID2024](https://zenodo.org/records/18968658) | Underlying electricity grid-mix data behind the Hub's `Electricity` sheet |
| [Cornerstone EEIO v1-2026 spend-based factors](https://zenodo.org/records/24951731) | Scope 3 spend-based factors (kg CO2e/USD) by sector, used for the hypothetical purchasing ledger |

Full provenance, vintages, and every labelled assumption are documented in [`methods_note.md`](methods_note.md).

## Reproducing this

```bash
pip install -r requirements.txt
bash scripts/download_data.sh          # ~650 MB download, one time
jupyter nbconvert --to notebook --execute --inplace carbon_inventory.ipynb
```

## Important caveats

- **The portfolio is a textual match**, not a verified ownership list: buildings whose `Property Name` / `Parent Property Name` contain "LeFrak" in the LL84 data. Some LeFrak-operated buildings with different naming may be missed.
- **The Scope 3 ledger is entirely hypothetical** — illustrative spend amounts, not real procurement data. It demonstrates the spend-based method only; it is not a real Scope 3 inventory.
- **Market-based Scope 2 is a simplified scenario**, not a GHG-Protocol-compliant market-based inventory (no residual-mix emission rate was available from the public data sources used — see `methods_note.md` §5).

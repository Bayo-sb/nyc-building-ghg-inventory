# Methods Note — Carbon Footprint Inventory, The LeFrak Organization (NYC Portfolio)

## 1. Organizational and operational boundary

**Entity:** The LeFrak Organization, a privately held NYC real estate owner/operator.

**Why this entity:** NYC's Local Law 84 (LL84) building energy/water disclosure dataset has no explicit "owner" field. LeFrak was identified by matching the substring "LeFrak" (case-insensitive) against the `Property Name` and `Parent Property Name` fields of the source file `NYC_Building_Energy_and_Water_Data_Disclosure_for_Local_Law_84_2023_to_Present_(Data_for_Calendar_Year_2022-Present)_20261213.csv`. This is a proxy for ownership, not a verified corporate-registry match — some LeFrak-branded or -managed buildings may be missed (different naming), and the match is purely textual.

**Portfolio composition:** 44 unique buildings (by `Property ID`), spanning 32 multifamily housing, 7 office, and a handful of retail/parking/senior-living/mailing-center properties, concentrated in Queens (LeFrak City and related holdings).

**Reporting year:** LL84 contains one row per building per calendar year (2022–2025 in this pull). For each building, the **most recently reported calendar year available** is used (predominantly 2025; a few buildings' latest available year is 2022 or 2024). This means the inventory is not a single, uniform calendar year across the portfolio — a limitation of the underlying disclosure cadence, not of this analysis.

**Operational control:** All emissions are attributed to LeFrak on an operational-control basis (the buildings LeFrak operates), consistent with how LL84 itself assigns reporting responsibility.

## 2. Scope definitions and what's included

| Scope | Included | Excluded |
|---|---|---|
| **Scope 1** | On-site stationary combustion: natural gas, fuel oil #1/#2/#4, fuel oil #5 & 6 (combined), diesel #2, propane, kerosene | Mobile combustion (fleet vehicles — not disclosed in LL84), fugitive refrigerant emissions (not disclosed in LL84) |
| **Scope 2** | Purchased electricity (grid purchase only — excludes self-consumed onsite renewable generation, which has no purchased-electricity emissions), purchased district steam and hot water, purchased district chilled water (electricity-equivalent) | None within LL84's reported purchased-energy categories |
| **Scope 3** | Category 1 (purchased goods & services), estimated via a small **hypothetical** spend ledger (see §6) | All other Scope 3 categories (business travel, employee commuting, waste, capital goods, etc.) — out of scope for this exercise |

LL84 does not disclose refrigerant inventories, fleet fuel use, or any Scope 3 activity data, so Scope 1 understates true Scope 1 (no fugitive emissions) and the Scope 3 figure here is illustrative only, not a real inventory category.

## 3. Data sources and vintages

| Source | Role | Vintage | Access |
|---|---|---|---|
| NYC Local Law 84 benchmarking disclosure | Activity data (fuel/electricity use, GFA, city-calculated emissions) | Pulled 2026-12-13; calendar years 2022–2025 | [NYC Open Data, dataset 5zyy-y8am](https://data.cityofnewyork.us/d/5zyy-y8am) |
| Cornerstone *Emission Factors Hub 2026* | Scope 1 stationary-combustion factors, steam/heat factor, GWPs | 2026 edition; methodologically identical to the EPA GHG Emission Factors Hub (Jan 2025 methodology) | Zenodo, DOI 10.5281/zenodo.20403776 (free, public) |
| Cornerstone *eGRID2024* re-release | Underlying electricity grid-mix data (the Hub's `Electricity` sheet is derived from this; not parsed separately in the notebook) | eGRID2024, published via Cornerstone March 2026 | Zenodo, DOI 10.5281/zenodo.18968658 (free, public) |
| Cornerstone *EEIO v1-2026 Spend-based GHG Emission Factors* | Scope 3 spend-based factors (kg CO2e/USD) by NAICS-like sector, USA, purchaser-price model | 2024 vintage (`2024PUR` sheet) | Zenodo, DOI 10.5281/zenodo.24951731 (free, public) |

Cornerstone Sustainability Data Initiative republishes EPA's own eGRID code/methodology and validated their eGRID2024 output against EPA's official release (<1% discrepancy per their published blog). These are not proprietary, paid datasets — they are free re-releases of public EPA-method data, used here because they are the most current available vintage (eGRID2024, Hub 2026).

## 4. Global Warming Potentials

AR6 100-year GWPs, as published in the Hub (consistent with current GHG Protocol guidance): **CO2 = 1, CH4 (non-fossil/combustion) = 27, N2O = 273.** The non-fossil CH4 GWP (27, not the fossil value of 29.8) is used because it applies to combustion emissions per the Hub's own documentation.

## 5. Key assumptions (all labelled in the notebook)

1. **Fuel Oil #5 & 6 → averaged factor.** LL84 reports these two fuels as one combined field; the notebook averages the Hub's "Residual Fuel Oil No. 5" and "Residual Fuel Oil No. 6" factors. The two factors are close (74.0 vs. 74.0 kg CO2/mmBtu), so this introduces negligible error.
2. **Diesel #2 → Distillate Fuel Oil No. 2 factor.** The Hub has no separate stationary-combustion diesel row; EPA convention treats diesel as equivalent to distillate fuel oil #2.
3. **District chilled water → electricity-equivalent.** No NYC-specific chilled-water emission factor exists in the public Hub/eGRID data. kBtu is converted to MWh (÷3,412, i.e. kBtu→kWh→MWh) and priced at the NYCW electricity factor, treating district chilling as electrically driven. This is immaterial here: zero LeFrak buildings report district chilled water use.
4. **Scope 2 location-based electricity boundary:** only `Electricity Use - Grid Purchase (kWh)` is priced with the grid factor. Onsite-renewable generation used onsite is excluded (it carries no purchased-electricity emissions in this accounting).
5. **Scope 2 market-based scenario is simplified, not GHG-Protocol-compliant.** A compliant market-based inventory requires supplier-specific or residual-mix emission rates. The public Cornerstone/eGRID release only provides generation-mix (`Total Output`) and non-baseload factors — not a residual-mix rate — so no compliant market-based factor is available from these sources. As a labelled scenario, any disclosed offsite green power purchase (`Green Power - Offsite (kWh)`) is treated as zero-emission against grid electricity, and the remainder still uses the NYCW location-based rate as a stand-in. For this portfolio the scenario is moot: no LeFrak building reports any offsite green power purchase, so the market-based scenario is numerically identical to location-based.
6. **Scope 3 purchasing ledger is entirely hypothetical.** No actual LeFrak procurement data was available or used. The nine line items (§6 below) are illustrative, order-of-magnitude spend guesses for a ~44-building, mixed multifamily/office portfolio, included only to demonstrate the spend-based method. This figure must not be read as LeFrak's actual Scope 3 footprint — it covers only a hypothetical slice of Category 1 (purchased goods & services), not any real Scope 3 category comprehensively.

## 6. Scope 3 hypothetical ledger categories

| Category | EEIO code | Factor (kg CO2e/USD, USA, 2024, purchaser price) |
|---|---|---|
| Buildings and dwellings services (janitorial, super/porter supplies, landscaping) | 561700 | 0.214 |
| Residential building repair and maintenance | 230302 | 0.233 |
| Waste management and remediation services | 562000 | 0.933 |
| Office supplies (not paper) | 339940 | 0.211 |
| Legal services | 541100 | 0.0284 |
| Accounting, tax preparation, bookkeeping, and payroll | 541200 | 0.0325 |
| Architectural, engineering, and related services | 541300 | 0.0794 |
| Insurance carriers, except direct life | 5241XX | 0.0217 |
| Investigation and security services | 561600 | 0.0677 |

## 7. Comparison with the city's reported emissions

LL84 itself carries NYC's own ENERGY STAR Portfolio Manager-calculated figures: `Direct GHG Emissions (Metric Tons CO2e)` (≈ Scope 1) and `Indirect (Location-Based) GHG Emissions (Metric Tons CO2e)` (≈ Scope 2 location-based). These are calculated by Portfolio Manager using its own (generally slightly older-vintage) EPA emission factors, not the Cornerstone Hub 2026/eGRID2024 factors used in this notebook.

For the LeFrak portfolio, the two approaches agree closely: this notebook's Scope 1 (32,551 t CO2e) is within **0.6%** of the city's reported Direct emissions (32,736 t CO2e); Scope 2 location-based (26,395 t CO2e) is within **2.1%** of the city's reported Indirect-location emissions (25,840 t CO2e). This close agreement is a sanity check on the fuel-factor mapping and electricity subregion choice, not a claim that the two methodologies are identical — remaining differences are attributable to factor vintage (this notebook uses the newer eGRID2024-based Hub 2026 release) and possible differences in how Portfolio Manager handles estimated/default meter values versus the raw reported values used here.

## 8. Limitations

- No Scope 1 fugitive/refrigerant emissions (not disclosed in LL84).
- No Scope 3 beyond the hypothetical, illustrative Category 1 slice.
- Market-based Scope 2 scenario is simplified (no residual-mix factor available from the public data sources used).
- Mixed reporting years across buildings (each building uses its own latest available year, not a single uniform year).
- Portfolio membership is a textual-match proxy for ownership, not a verified corporate-registry list.

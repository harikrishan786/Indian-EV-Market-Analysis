# Indian EV Dataset Analysis

## Overview
An exploratory portfolio project using Python and PostgreSQL to investigate vehicle records, manufacturer representation, geographical distribution and recorded electric range in a Kaggle dataset. The dataset is not independently verified and should not be interpreted as official Indian EV sales or registration statistics.

## Dataset
- Source: [India EV Dataset — Kaggle](https://www.kaggle.com/datasets/minalchoudhary/india-ev-dataset)
- 25,533 records, 14 original columns
- 8 manufacturers, 15 states, 35 cities
- Model years: 2018–2024

## Tools
Python, Pandas, NumPy, Matplotlib, Seaborn, Jupyter Notebook, PostgreSQL and pgAdmin.

## Methodology
1. Inspect dimensions, data types, missing values and duplicate records and vehicle IDs.
2. Standardize column names and check numerical values.
3. Create electric range categories.
4. Perform univariate and bivariate exploratory analysis using aggregations, cross-tabulations and visualizations.
5. Use PostgreSQL queries for business metrics, grouping, ranking and comparative analysis.

## Key findings
- The dataset contains 25,533 records, with an average recorded electric range of 298.30 (source unit unverified).
- The notebook reports approximately 84.9% BEV and 15.1% PHEV records.
- The notebook identifies Tata Motors as the most represented manufacturer and Chennai as the most represented city.
- The notebook reports average recorded ranges of 298.5 for BEVs and 297.3 for PHEVs, a difference of approximately 1.2 units.

## Recommendations
Use manufacturer, location and range comparisons to formulate hypotheses for further research. Validate manufacturer-model mappings, vehicle classifications, geographic fields, currency and range units against reliable sources before making commercial decisions.

## Limitations
The source provenance is unverified. Some manufacturer-model pairings appear inconsistent, including Tata Motors with S1 Pro and BYD India with XUV400. Model year is not sales or registration year. Record counts do not establish actual sales, market share or customer demand. SQL results should be verified against the final cleaned CSV; the notebook's range binning and model-year validation should be corrected before publication.

## Suggested repository structure
```text
EV-Market-Analysis/
├── data/
│   └── cleaned_ev_data.csv
├── notebooks/
│   └── Indian_EV_Market_Analysis.ipynb
├── sql/
│   └── business_analysis.sql
├── visualizations/
└── README.md
```
Include source data only if its license permits redistribution.

## Reproduce
Open the notebook in Jupyter, update the CSV path to your local dataset, and run the cells in order. Create a PostgreSQL table matching the final CSV column order and compatible data types, import the CSV with the header option enabled, and execute the SQL queries individually.

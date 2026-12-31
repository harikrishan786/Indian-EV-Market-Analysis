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


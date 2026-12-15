# Mega Supermart – Store Performance and Customer Behaviour Analysis

## Project Overview

This project examines sales performance, customer footfall and the relationship between daily store visitors and net sales across three Mega Supermart stores in Western Canada.

The analysis covers 2024 and 2025 and was completed as part of the RealCare Tech Mark Data Analytics Mentorship Programme (RDAMP).

## Project Scope

The project focuses on three stores:

- **ST02:** Edmonton
- **ST09:** Brandon
- **ST10:** Regina

The project addresses two principal business questions:

1. How did store performance change between 2024 and 2025?
2. Do days with higher customer footfall tend to generate higher net sales?

## Tools and Technologies

- **MySQL:** Data inspection, preparation and SQL analysis.
- **Python:** Exploratory data analysis, visualisation and statistical analysis.
- **Power BI:** Interactive dashboard development.
- **Jupyter Notebook:** Python analysis environment.

## Repository Structure

```text
mega-supermart-store-performance/
│
├── README.md
│
├── SQL/
│   └── Task3_Compiled_SQL_Work.sql
│
├── Python/
│   ├── README.md
│   ├── Mega_Supermart_Task3_Q2_Annotated(1).ipynb
│   └── Datasets/
│       ├── README.md
│       └── Prepared_Datasets.zip
│
├── Data Preparation/
│   ├── README.md
│   ├── Data Preparation Handover Report
│   ├── 01_setup_profiling.sql
│   ├── 02_cleaning.sql
│   ├── 03_relationships.sql
│   └── 04_metrics_views.sql
│
├── Question 1/
│   ├── README.md
│   └── Question 1 Analysis ZIP
│
├── Power BI/
│   ├── README.md
│   └── Group3_Task3_Sales_and_Footfall.pbix
│
└── Reports/
    └── README.md
```

The repository includes individual analytical contributions, group preparation materials, Question 1 analysis and the group's Power BI dashboard.
## Individual Contributions

This was a group project involving four members.

My individual contributions included:

- Compiling SQL data preparation and analytical queries.
- Conducting the Python analysis for Question 2.
- Developing scatter plots to examine the relationship between daily visitors and net sales.
- Calculating Pearson and Spearman correlation coefficients.
- Conducting IQR-based outlier sensitivity analysis.
- Interpreting the analytical findings and documenting limitations.

Other group members contributed the main data preparation handover, Question 1 analysis and Power BI dashboard.

## Analytical Considerations

- The analysis covers both leap year 2024 (366 days) and 2025 (365 days).
- Correlation indicates association, not causation.
- IQR-flagged observations were investigated rather than automatically treated as errors.
- Purchase conversion is based on matched purchase transactions and observed footfall. It is an operational proxy, not a measure of unique-customer conversion.

## Project Status

Project files, analytical outputs and supporting documentation are being organised for reproducibility and portfolio presentation.

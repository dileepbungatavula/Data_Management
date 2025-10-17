#  Data Management Workflow (Synthetic Example)

This repository demonstrates a complete **data management and reporting workflow** using
synthetic healthcare datasets.  
It replicates the type of data processing performed in research analytics environments
like **Harvard T.H. Chan School of Public Health (CAUSALab)** — from raw data intake to
final analytic summaries and automated reporting.

---

##  Project Overview

This end-to-end workflow showcases skills in **R** and **Python** for health data management,
cleaning, merging, and automated report generation.  
It’s designed to demonstrate practical data-engineering capabilities applicable in
public health research, data science, and causal inference analysis.

---

##  Folder Structure

health-data-management-project/
│
├── data/ # Synthetic input data
│ ├── patients.csv
│ ├── providers.csv
│ └── claims.csv
│
├── outputs/ # Cleaned and merged datasets
│ ├── merged_health_data.csv
│ └── summary_table.csv
│
├── reports/ # Final Excel report and visual chart
│ ├── health_summary_report_YYYYMMDD.xlsx
│ └── top_states_claims.png
│
└── scripts/ # Reproducible source code
├── generate_synthetic_health_data.R
├── 01_clean_merge_data.R
└── 03_generate_summary_report.py



---

##  Workflow Steps

| Step | Script | Description |
|------|---------|-------------|
| **1️⃣ Data Generation** | `generate_synthetic_health_data.R` | Creates synthetic patient, provider, and claim datasets with realistic health variables. |
| **2️⃣ Cleaning & Merging** | `01_clean_merge_data.R` | Cleans and merges datasets, adds derived variables (e.g., `age`, `length_of_stay`, `age_group`, `recent_claim`). |
| **3️⃣ Automated Reporting** | `03_generate_summary_report.py` | Reads the merged dataset, creates aggregated summaries by state, specialty, and age group, and exports Excel + chart outputs. |

---

##  Tools & Libraries

###  R (4.5.1)
Used for data creation, cleaning, and transformation.

Key Packages:
- `dplyr` — data wrangling and summarization  
- `lubridate` — date transformations and age calculations  
- `ggplot2` — data visualization  
- `jsonlite` — JSON processing support for R extension  

###  Python (3.9+)
Used for reporting, analytics, and visualization.

Key Packages:
- `pandas` — data analysis and Excel export  
- `xlsxwriter` — Excel report generation  
- `matplotlib` — chart visualization  
- `numpy` — numerical operations  

###  Environment
- **VS Code** with R & Python extensions  
- **GitHub** for version control  
- Works on Windows 10 / 11

---

##  Outputs

| File | Description |
|------|--------------|
| `merged_health_data.csv` | Fully cleaned and merged dataset |
| `summary_table.csv` | Aggregated summary by state, gender, and specialty |
| `health_summary_report_YYYYMMDD.xlsx` | Final 3-sheet summary Excel report |
| `top_states_claims.png` | Bar chart of top 5 states by total claims |

---

##  Reproducibility

Run the scripts in order:

```bash
Rscript scripts/generate_synthetic_health_data.R
Rscript scripts/01_clean_merge_data.R
python scripts/03_generate_summary_report.py


All data are synthetic (randomly generated) — no real patient or PHI data are used.
Each script is self-contained and can be rerun without modification.

 Example Output Preview

Excel Sheets:

By_State – Claim volume and average payment by state

By_Specialty – Summary of claims by provider specialty

By_AgeGroup – Distribution by patient age group

Chart:

top_states_claims.png – Visualization of top 5 states by total claims

 Author

Dileep Kumar Bungatavula
 bdileepkumar06@gmail.com

 Kent, OH, USA

 Notes

This project demonstrates practical data-handling, automation, and documentation practices modeled after academic and research programming workflows (e.g., Harvard CAUSALab).
All data and outputs are synthetic and for demonstration purposes only.
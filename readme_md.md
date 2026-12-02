# Healthcare Appointments No-Show & Risk Analysis

An end-to-end data analytics project analyzing **110,527 healthcare appointment records** using **Python, SQL, and Power BI** to uncover no-show patterns across waiting time, age groups, neighbourhoods, and SMS reminders.

## Dashboard Preview
![Dashboard Preview](Dashboard.png)

## Key Metrics Overview
- **Total Appointments:** 110,527
- **Total No-Shows:** 22,319
- **No-Show Rate:** 20.19%
- **Show-Up Rate:** 79.81%

## Key Insights & Operational Takeaways
- **Waiting Time Drives Drop-Off:** Appointments with longer wait times show noticeably higher no-show rates compared to same-day bookings (4.6% on same day vs. 33.4% for 15+ days), making early slot release and buffer scheduling critical.
- **Demographic & Location Patterns:** High-risk neighbourhoods (filtered for 500+ appointments) and younger cohorts (Teens 13–18 at 26.5% and Young Adults 19–35 at 24.1%) exhibit elevated no-show rates, enabling targeted reminder outreach.
- **SMS Reminder Impact:** Comparing no-show rates across waiting groups with and without SMS reminders highlights where automated notifications reduce drop-offs and where two-way confirmations are needed.

## Tech Stack & Tools
- **Data Cleaning & Feature Engineering:** Python (Pandas, NumPy)
- **Exploratory & Aggregated Analysis:** SQL
- **Interactive Visualization & DAX:** Power BI Desktop
- **Version Control & Documentation:** Git & GitHub

## Repository Structure
- `healthcare_data_cleaning.ipynb` — Data cleaning, handling inconsistencies, and creating derived features (`Waiting_Group`, `Age_Group`, etc.)
- `healthcare_noshow_analysis.sql` — SQL queries for KPIs, waiting-time trends, age/neighbourhood breakdowns, and SMS impact
- `Healthcare_NoShow_Risk_Analysis.pbix` — Interactive Power BI dashboard with slicers, DAX measures, and drill-down visuals
- `Dashboard.png` — Static snapshot of the Power BI dashboard
- `README.md` — Project documentation and summary

## Dataset
- Kaggle Healthcare Appointments dataset (May 2016, 110,527 records). Raw/cleaned CSV files can be placed in a local `data/` folder (or referenced via dataset source if excluded from Git).

## How to View
1. Clone or download the repository.
2. Open `Healthcare_NoShow_Risk_Analysis.pbix` in **Power BI Desktop** to interact with filters and slicers.
3. Inspect `healthcare_data_cleaning.ipynb` and `healthcare_noshow_analysis.sql` to review the data preparation and analytical logic.
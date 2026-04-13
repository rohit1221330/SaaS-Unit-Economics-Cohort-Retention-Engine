# 🚀 SaaS Unit Economics & Cohort Retention Engine

## 📌 Project Overview
This project is an end-to-end **Data Engineering, Financial Modeling, and Analytics Pipeline** designed to evaluate the health of a B2B SaaS business. Simulating 24 months of highly relational business data, this project transforms raw user interactions into executive-level Revenue Operations (RevOps) insights. 

The primary objective is to solve a classic CFO dilemma: **"Are we acquiring the right customers, and are they staying long enough to make us profitable?"**

## 🛠️ Tech Stack & Architecture
* **Python (Pandas, Numpy, Faker):** Synthetic Data Generation Engine & Financial ETL.
* **MySQL:** Relational Data Warehousing & Advanced Querying.
* **SQLAlchemy:** Database connection and data ingestion.
* **Power BI & DAX:** Executive Dashboarding and visual storytelling.



## 📂 Repository Structure
```text
├── python_scripts/
│   ├── 01_data_generation_engine.ipynb    # Generates synthetic data & loads to MySQL
│   └── 02_financial_modeling_etl.ipynb    # Calculates LTV/CAC & creates Reporting Tables
├── sql_scripts/
│   └── cohort_retention_analysis.sql      # Advanced CTEs for Cohort Matrix
├── dashboard/
│   ├── saas_executive_dashboard.pbix      # Interactive Power BI File
│   └── dashboard_preview.png              # Screenshot of the final dashboard
└── README.md
```

## ⚙️ The Pipeline: Step-by-Step Execution

### Phase 1: Relational Data Simulation (Python to MySQL)
Real-world data is rarely flat. I built a Python engine using the `Faker` library to simulate 3 interconnected tables (`users`, `subscriptions`, `marketing_spend`).
* **Business Logic Embedded:** Modeled realistic conversion lags (0-7 days from signup to subscription) and inverse churn relationships (e.g., Enterprise tier customers have a 5% churn rate, while Basic tier users have a 45% churn rate).

### Phase 2: Advanced SQL Cohort Analysis
Instead of basic aggregations, I utilized **Common Table Expressions (CTEs)**, `COALESCE` functions, and conditional pivoting (`SUM(CASE WHEN...)`) directly inside MySQL to build a dynamic 24-month User Cohort Retention Matrix. This tracks user survival from Month 1 to Month 12.

### Phase 3: Financial Modeling (Unit Economics)
Pulled the aggregated data back into Python to calculate core SaaS metrics channel-wise. The metrics were calculated using the following financial formulas:

* **ARPU (Average Revenue Per User):** $$ARPU = \frac{Total\_MRR}{Total\_Users}$$
* **CAC (Customer Acquisition Cost):** $$CAC = \frac{Total\_Marketing\_Spend}{New\_Users\_Acquired}$$
* **LTV (Customer Lifetime Value):** $$LTV = \frac{ARPU}{Churn\_Rate}$$
* **The Golden Ratio:** $$Ratio = LTV : CAC$$

These calculated metrics were then pushed back into MySQL as dedicated `rpt_` (Reporting) tables to maintain a clean Data Mart architecture.

### Phase 4: Executive CFO Dashboard (Power BI)
Connected Power BI directly to the MySQL reporting tables to build a dark-themed, corporate-grade dashboard.
* **Features:** Custom DAX measures for percentage scaling, dynamically formatted Heatmap matrix for cohort drop-offs, and a chronological Line/Bar chart comparing MRR growth against Marketing Cash Burn.

---

## 📊 Key Business Insights
* **The "Golden Ratio" Achieved:** The overall LTV:CAC ratio for paid channels (Google Ads and LinkedIn) exceeded the **3x industry benchmark**, indicating highly profitable scaling.
* **Volume vs. Quality Dilemma:** Google Ads drove the highest user volume at the lowest CAC ($61). However, LinkedIn acquired higher-quality B2B clients, yielding the lowest churn rate (22%) and the highest LTV ($286).
* **Cohort Stickiness:** The retention heatmap revealed a steep drop-off at Month 6 for Basic plan users. **Recommendation:** Deploy targeted lifecycle marketing or discount incentives at the 5-month mark to extend customer lifespan.

---

## 💻 How to Run This Project Locally
1. Clone this repository.
2. Ensure you have **MySQL** installed and running. Create a schema named `saas_analytics`.
3. Install the required Python libraries: `pip install pandas numpy sqlalchemy pymysql faker`.
4. Update the database credentials (`db_url`) in the Jupyter notebooks.
5. Run `01_data_generation_engine.ipynb` first to populate the database.
6. Run `02_financial_modeling_etl.ipynb` to calculate metrics and generate reporting tables.
7. Open `saas_executive_dashboard.pbix` in Power BI Desktop and refresh the data source to view the dashboard.

<br>

*Developed as part of an advanced Data Analytics & Financial Modeling portfolio.*

# FinTech Loan Default Risk & Credit Portfolio Analytics

An end-to-end Data Analytics project built with **Python (Jupyter Notebook)**, **MySQL**, and **Power BI** using a real-world credit risk dataset (32,000+ loan records) to analyze Non-Performing Assets (NPA), default drivers, and borrower risk segments.

## Project Workflow
1. **Data Cleaning & EDA (Python / Jupyter Notebook):** Inspected missing values and duplicates, removed impossible outliers (`person_age > 100`, `person_emp_length > 60`), imputed missing interest rates and employment length using medians, engineered `income_band` and `default_label` columns, and created a 4-panel EDA visual (`Charts.png`).
2. **Risk Queries (MySQL):** Loaded `clean_credit_risk.csv` into MySQL and executed 10 analytical queries covering `CASE WHEN` DTI buckets, CTEs, subqueries, `HAVING`, and Window Functions (`DENSE_RANK`, `NTILE(4)`, running total `SUM() OVER`) to identify high-risk loan grades, loan purposes, and prior-default impacts.
3. **Interactive Dashboard (Power BI):** Built DAX measures (`Total Loans`, `Total Disbursed`, `NPA Amount`, `Default Rate %`, `Avg Interest Rate %`) with dynamic slicers for Loan Grade, Loan Purpose, Home Ownership, and Income Band.

## Dashboard Preview
![Power BI Dashboard](Dashboard.png)

## Exploratory Data Analysis (Python)
![Python EDA Charts](Charts.png)

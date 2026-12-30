# 🏦 Oracle SQL & Power BI — Bank Loan Portfolio & Risk Analysis

Transforming 38,576 bank loan records into an audit-ready, interactive executive view using Oracle SQL and Power BI: KPIs validated, portfolio risk segmented, trends visualized, and loan-level details made traceable.

![SQL](https://img.shields.io/badge/SQL-Oracle-red) ![BI](https://img.shields.io/badge/BI-Power%20BI-yellow) ![Status](https://img.shields.io/badge/Status-Complete-brightgreen) ![Type](https://img.shields.io/badge/Type-Data%20Analysis-blue)

## 📌 Overview

This end-to-end financial analytics project analyzes **38,576 bank loan records** from 2021 to evaluate lending volume, borrower credit risk, repayment recovery, and seasonal trends. Every KPI and dimensional breakdown was first validated using **Oracle SQL** and then modeled into an interactive 3-page **Power BI** executive dashboard.

To help bank leadership monitor portfolio health and make data-driven lending decisions, the report answers four core questions:

1. **Lending Performance & Momentum:** How are loan applications, funded capital, cash collections, interest rates, and Debt-to-Income (DTI) ratios trending overall, Month-to-Date (**MTD, December 2021**), and Month-over-Month (**MoM**)?
2. **Portfolio Risk Segmentation:** What share of the portfolio consists of performing **Good Loans** (`Fully Paid` and `Current`) versus defaulted **Bad Loans** (`Charged Off`), and what is the net financial impact of defaults?
3. **Borrower & Regional Trends:** How does lending demand vary by **month**, **US state**, **loan term**, **employment length**, **loan purpose**, and **home ownership**?
4. **Granular Auditability:** Can analysts drill down to individual loan records (`ID`, `Grade`, `Issue Date`, `Installment`, `Int Rate`) filtered by state, credit grade, and good vs. bad loan?

> 🎓 **Guided project:** built by following [this video tutorial](https://youtu.be/3I8wd1AShXs) to practise Oracle SQL and Power BI.

## 🗂️ Dataset

A bank loan dataset (`financial_loan.csv`) with **38,576 records** and **24 columns**. Key fields used in this analysis include:

| Column | Description |
| :--- | :--- |
| ID | Unique loan record identifier |
| Issue Date | Date the loan was issued |
| Loan Status | `Fully Paid`, `Current`, or `Charged Off` |
| State | Borrower's US state |
| Term | Loan term (36 or 60 months) |
| Employment Length | Borrower's length of employment |
| Purpose | Reason for the loan |
| Home Ownership | Borrower's housing status |
| Grade | Credit grade |
| Int Rate | Interest rate |
| DTI | Debt-to-Income ratio |
| Installment | Loan installment amount |
| Funded Amount | Capital disbursed |
| Amount Received | Cash collected from the borrower |

## 🛠️ Tools & Environment

- **Language:** Oracle SQL 
- **Visualization:** Microsoft Power BI Desktop
- **Data Modeling:** Power Query, DAX Time Intelligence, Field Parameters, Edit Interactions
- **Version Control:** Git & GitHub

## 🔧 Project Workflow

### 1. Data Validation (Oracle SQL)
Before building visuals, the `FINANCIAL_LOAN` table was audited to confirm schema types (`USER_TAB_COLUMNS`) and zero missing `ISSUE_DATE` values.

### 2. KPI Verification (Oracle SQL)
Established exact baseline figures to verify the dashboard against:

| Metric | Full-Year Total (2021) | MTD (Dec 2021) | PMTD (Nov 2021) | MoM Change |
| :--- | :---: | :---: | :---: | :---: |
| **Total Loan Applications** | **38,576** (`38.6K`) | **4,314** (`4.3K`) | **4,035** (`4.0K`) | **+6.91%** |
| **Total Funded Amount** | **$435.8M** (`$435,757,075`) | **$54.0M** (`$53,981,425`) | **$47.8M** (`$47,754,825`) | **+13.04%** |
| **Total Amount Received** | **$473.1M** (`$473,070,933`) | **$58.1M** (`$58,074,380`) | **$50.1M** (`$50,132,030`) | **+15.84%** |
| **Average Interest Rate** | **12.05%** | **12.36%** (`12.4%`) | **11.94%** (`11.9%`) | **+3.52%** |
| **Average DTI** | **13.33%** | **13.67%** (`13.7%`) | **13.30%** (`13.3%`) | **+2.7%** |

### 3. Built a Continuous Calendar Table
Created `Date Table = CALENDAR(MIN('financial_loan'[issue_date]), MAX('financial_loan'[issue_date]))` with `Month Number` and chronologically sorted `Month` columns, linked via a **1-to-Many (`1:*`)** relationship to `financial_loan[issue_date]`.

### 4. Implemented Time Intelligence Measures
Used `TOTALMTD` for current month metrics, `CALCULATE(..., DATESMTD(DATEADD(..., -1, MONTH)))` for prior month baselines, and `DIVIDE` for safe MoM percentage growth.

### 5. Classified Portfolio Risk
Created a `Good Loan vs Bad Loan` column grouping `Fully Paid` and `Current` loans separately from `Charged Off` loans, using `ALL()` in ratio denominators to prevent cross-filter distortion.

### 6. Added a Dynamic Field Parameter
Configured a `Measure` slicer that switches all six visuals on the **Overview** page between **Total Loan Applications**, **Total Funded Amount**, and **Total Amount Received**.

### 7. Designed the 3-Page Dashboard

**📊 Summary Dashboard**
Tracks top-level KPIs (Total, MTD, MoM), compares **Good Loans Issued (`86.2%` / `33.2K` loans)** against **Bad Loans Issued (`13.8%` / `5.3K` loans)**, and breaks down all metrics by `Loan Status`.

![Summary Dashboard](screenshots/summary_dashboard.png)

**🗺️ Overview Dashboard**
Explores six dimensions (**Monthly Trend**, **State Map**, **Loan Term**, **Employee Length**, **Loan Purpose**, **Home Ownership**), controlled by the **Measure** selector and global slicers.

![Overview Dashboard](screenshots/overview_dashboard.png)

**🔍 Details Dashboard**
A row-level audit table displaying `ID`, `Purpose`, `Home Ownership`, `Grade`, `Issue Date`, `Total Funded Amount`, `Int Rate`, `Installment`, and `Total Amount Received`.

![Details Dashboard](screenshots/details_dashboard.png)

Full SQL queries are available in [bank_loan_verification.sql](sql/bank_loan_verification.sql).

## 💡 Key Business Insights

- **Strong Net Portfolio Profitability:** Across all 38,576 loans, the bank disbursed **$435.8M** and collected **$473.1M**, a net positive cash inflow of **+$37.3M** (+8.56% return on funded capital).
- **Loan Quality vs. Charge-Off Loss:** **86.2%** of applications (`33,243` loans) are Good Loans, returning **$435.8M** on **$370.2M** funded. The other **13.8%** (`5,333` loans) were Charged Off, recovering only **$37.3M** against **$65.5M** funded (a **$28.2M** principal shortfall).
- **Accelerating Year-End Demand:** Applications grew **+6.91% MoM** in December 2021 (`4,314` vs. `4,035`), while funded capital rose **+13.0% MoM**, indicating larger average loan sizes toward year-end.
- **Purpose:** **Debt consolidation** is the #1 driver of borrowing (`18.2K` applications, ~47% of volume), followed by **credit card** refinancing (`5.0K`).
- **Term & Stability:** **73.2%** (`28.2K`) of borrowers choose **36-month** loans over 60-month loans (`26.8%`), and borrowers with **10+ years** of employment are the largest segment (`8.9K` applications).
- **Housing Status:** **Renters (`18.4K`)** and **Mortgage holders (`17.2K`)** account for over 92% of applications.

## ✅ Skills Demonstrated

- **Oracle SQL:** conditional aggregations, date functions, safe division, and system views
- **DAX:** time intelligence, MoM growth, and filter context control
- **Data Modeling:** star-schema date table and one-to-many relationships
- **Dashboard Design:** KPI reporting, field parameters, slicers, and drill-down tables
- **Financial Analysis:** portfolio risk segmentation and recovery analysis

## ▶️ How to Run

1. Clone the repository:
   ```bash
   git clone https://github.com/<your-username>/Bank-Loan-Analysis-SQL-PowerBI.git
   ```
2. Import `dataset/financial_loan.csv` into an Oracle SQL environment as `FINANCIAL_LOAN`.
3. Run `sql/bank_loan_verification.sql` in a SQL worksheet.
4. Open `powerbi/Bank_Loan_Analysis.pbix` in **Microsoft Power BI Desktop**.
5. To refresh the data, go to **Transform data → Data source settings** and point to `dataset/financial_loan.csv`.

## 📁 Repository Structure

```text
Bank-Loan-Analysis-SQL-PowerBI/
│
├── dataset/
│   └── financial_loan.csv            # Raw dataset (38,576 records, 24 columns)
├── sql/
│   └── bank_loan_verification.sql    # KPI & chart verification scripts
├── powerbi/
│   └── Bank_Loan_Analysis.pbix       # Interactive 3-page Power BI report
├── screenshots/
│   ├── summary_dashboard.png         # Page 1: Executive Summary
│   ├── overview_dashboard.png        # Page 2: Dimensional & Trend Overview
│   └── details_dashboard.png         # Page 3: Loan-Level Grid
└── README.md                         # Project documentation
```

## 🤝 Connect

If you have feedback, questions, or just want to talk data, feel free to reach out or open an issue on this repo!
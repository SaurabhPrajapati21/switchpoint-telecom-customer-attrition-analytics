# SWITCHPOINT — Project Methodology

## 1. Project Overview

SWITCHPOINT is a Telecom Customer Attrition and Retention Analytics project designed to analyze customer churn, identify high-risk customer segments, and generate actionable business insights.

The project follows a structured analytics workflow using Python, MySQL, and Power BI.

## 2. Dataset

- **Dataset:** IBM Telco Customer Churn
- **Total Records:** 7,043 customers
- **Total Columns:** 33
- **Target Variable:** Churn Label
- **Business Domain:** Telecommunications

The dataset includes customer demographics, subscription services, contract details, billing information, charges, and churn status.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and exploratory data analysis |
| Pandas | Data manipulation and preparation |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Jupyter Notebook | Interactive analysis |
| MySQL | Data storage and SQL analysis |
| SQL | Business queries and customer segmentation |
| Power BI | Interactive dashboard development |
| DAX | KPI and measure calculations |
| Git & GitHub | Version control and project hosting |

## 4. Project Workflow

### Phase 1: Data Understanding

- Loaded and inspected the original dataset.
- Examined dataset dimensions, column names, and data types.
- Reviewed missing values and duplicate records.
- Identified the churn variable and relevant business dimensions.

### Phase 2: Data Cleaning Using Python

- Inspected missing and inconsistent values.
- Checked duplicate records and CustomerID uniqueness.
- Handled blank values in the Total Charges column.
- Converted Total Charges to a numeric format.
- Validated the cleaned dataset.
- Exported the prepared dataset for SQL analysis and Power BI.

**Output:** `data/processed/cleaned_telco_churn.csv`

### Phase 3: Exploratory Data Analysis

Performed exploratory analysis to understand:

- Overall customer churn and retention.
- Churn across contract types.
- Churn by internet service and payment method.
- Customer tenure and monthly charges.
- Customer demographic segments.
- Differences between churned and retained customers.

The analysis identified an overall churn rate of **26.54%**.

### Phase 4: SQL Analysis Using MySQL

- Created the `customer_churn_analysis` database.
- Imported the cleaned dataset into MySQL.
- Validated the imported records and columns.
- Developed and executed 40 analytical SQL queries.
- Used aggregations, filtering, grouping, sorting, and calculated metrics.
- Analyzed churn across customer segments and service categories.

**Output:** `sql/switchpoint_customer_churn_analysis.sql`

### Phase 5: Power BI Dashboard

Developed an interactive dashboard to present the key findings.

The dashboard includes:

- Total customers.
- Churned customers.
- Churn rate.
- Retention rate.
- Average monthly charges.
- Average customer tenure.
- Churn analysis by contract, tenure, payment method, and customer segments.
- Interactive slicers for customer segmentation.

DAX measures were used to calculate key performance indicators.

**Output:** `powerbi/SWITCHPOINT_Telecom_Customer_Churn_Analysis.pbix`

### Phase 6: Business Insights and Recommendations

Interpreted the analytical results to identify high-churn customer segments and potential retention opportunities.

Recommendations focused on early customer engagement, contract retention, payment methods, fiber optic customer experience, and pricing.

## 5. Data Validation

The final cleaned dataset was checked for:

- Expected record count of 7,043.
- Unique CustomerID values.
- Duplicate records.
- Missing values in important analytical columns.
- Correct churn distribution.
- Consistency of key churn metrics between Python and SQL.

Missing Churn Reason values for customers who did not churn were treated as expected because those customers had no churn reason.

## 6. Project Deliverables

| Deliverable | Location |
|---|---|
| Cleaned dataset | `data/processed/cleaned_telco_churn.csv` |
| Python notebook | `notebooks/01_data_cleaning.ipynb` |
| SQL analysis | `sql/switchpoint_customer_churn_analysis.sql` |
| Power BI dashboard | `powerbi/SWITCHPOINT_Telecom_Customer_Churn_Analysis.pbix` |
| Dashboard screenshots | `images/` |
| Business insights | `docs/business_insights.md` |
| Project methodology | `docs/project_methodology.md` |

## 7. Final Outcome

The project demonstrates an end-to-end data analytics workflow, from raw data preparation and exploratory analysis to SQL-based investigation, interactive dashboard development, and business recommendations.

It provides a structured view of customer attrition patterns and demonstrates how data analysis can support customer retention decision-making.
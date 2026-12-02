# SWITCHPOINT — Telecom Customer Attrition & Retention Analytics

An end-to-end data analytics project focused on understanding customer churn patterns, identifying high-risk customer segments, and developing actionable retention strategies using Python, MySQL, and Power BI.

## Dashboard Preview

![SWITCHPOINT Power BI Dashboard](images/dashboard_overview.png)

## Project Overview

Customer churn is a major challenge for subscription-based businesses. This project analyzes telecom customer data to identify the factors associated with customer attrition and uncover opportunities to improve customer retention.

The analysis covers data cleaning, exploratory data analysis, SQL-based business analysis, and interactive dashboard development.

**Business objective:** Understand why customers leave, identify customer segments with higher churn rates, and recommend data-driven retention strategies.

## Project Workflow

![SWITCHPOINT Project Workflow](images/project_workflow.png)

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and exploratory data analysis |
| Pandas & NumPy | Data manipulation and preparation |
| Matplotlib & Seaborn | Data visualization |
| MySQL | Business analysis using SQL |
| Power BI | Interactive dashboard development |
| DAX | KPI calculations and measures |
| Jupyter Notebook | Python analysis environment |

## Dataset Overview

- **Dataset:** IBM Telco Customer Churn
- **Total records:** 7,043 customers
- **Total columns:** 33
- **Target variable:** Churn Label
- **Analysis type:** Customer attrition and retention analysis

The dataset contains customer demographics, services, contract details, payment methods, tenure, monthly charges, total charges, and churn information.

## Analysis Process

### 1. Data Cleaning & Exploratory Data Analysis — Python

- Inspected dataset structure, data types, and missing values.
- Checked and handled duplicate records.
- Cleaned blank values in the Total Charges column.
- Validated customer records and churn labels.
- Performed exploratory analysis to identify churn patterns.
- Compared churn across customer segments.

![Python EDA Screenshot](images/python_eda.png)

### 2. Business Analysis — MySQL

Created a MySQL database and performed analytical queries to investigate:

- Overall customer churn and retention.
- Churn by contract type.
- Churn by internet service.
- Churn by payment method.
- Customer tenure and monthly charges.
- Customer demographic segments.
- Revenue-related patterns.

The SQL analysis includes 40 analytical queries.

![SQL Analysis Screenshot](images/sql_analysis.png)

### 3. Interactive Dashboard — Power BI

Developed an interactive dashboard to monitor key business metrics and explore customer churn patterns.

**Key dashboard metrics:**
- Total Customers
- Churned Customers
- Churn Rate
- Retention Rate
- Average Monthly Charges
- Average Customer Tenure

**Dashboard analysis includes:**
- Churn by tenure group.
- Contract distribution.
- Churn by payment method.
- Churn by contract type.
- Churn by senior citizen status.
- Churn versus retention by internet service.
- Interactive filters for gender, contract, and internet service.

## Key Business Findings

![SWITCHPOINT Key Findings](images/key_findings.png)

| Finding | Result |
|---|---:|
| Total Customers | 7,043 |
| Churned Customers | 1,869 |
| Overall Churn Rate | 26.54% |
| Retention Rate | 73.46% |
| Month-to-Month Contract Churn | 42.71% |
| One-Year Contract Churn | 11.27% |
| Two-Year Contract Churn | 2.83% |
| Electronic Check Churn | 45.29% |
| Fiber Optic Churn | 41.89% |

### Additional Insights

- Month-to-month customers show substantially higher churn than customers with longer contracts.
- Electronic check users have the highest churn rate among the payment methods analyzed.
- Fiber optic customers show a higher churn rate than DSL and customers without internet service.
- Churned customers have a lower average tenure than retained customers.
- Churned customers have higher average monthly charges than retained customers.

## Business Recommendations

1. **Improve early customer retention:** Introduce onboarding support and proactive engagement during the first months of service.
2. **Encourage longer contracts:** Offer suitable incentives to month-to-month customers to improve long-term retention.
3. **Investigate electronic check churn:** Understand payment-related friction and encourage convenient automatic payment options.
4. **Improve fiber optic customer experience:** Investigate service quality, pricing, and support issues affecting fiber optic customers.
5. **Review pricing and perceived value:** Examine whether higher monthly charges are associated with dissatisfaction or cancellations.

*Note: These findings show associations in the dataset and do not establish causation.*

## Repository Structure

```text
switchpoint-telecom-customer-attrition-analytics/
│
├── data/
│   ├── raw/
│   └── processed/
│       └── cleaned_telco_churn.csv
│
├── notebooks/
│   └── 01_data_cleaning.ipynb
│
├── sql/
│   └── switchpoint_customer_churn_analysis.sql
│
├── powerbi/
│   └── SWITCHPOINT_Telecom_Customer_Churn_Analysis.pbix
│
├── images/
│   ├── dashboard_overview.png
│   ├── python_eda.png
│   ├── sql_analysis.png
│   ├── project_workflow.png
│   └── key_findings.png
│
├── docs/
│   ├── business_insights.md
│   └── project_methodology.md
│
├── reports/
│   └── executive_summary.pdf
│
├── README.md
└── .gitignore
```

## Project Deliverables

- Python notebook for data cleaning and exploratory analysis.
- Cleaned customer churn dataset.
- SQL script containing analytical queries.
- Interactive Power BI dashboard.
- Business insights and methodology documentation.
- Executive summary PDF.
- Project screenshots and visual summaries.

## How to Explore the Project

1. Review the Power BI dashboard preview above.
2. Explore the Python notebook for data cleaning and EDA.
3. Run the SQL script in MySQL to examine the business analysis.
4. Open the Power BI `.pbix` file to interact with the dashboard.
5. Read the documentation and executive summary for findings and recommendations.

## Author

**Saurabh Prajapati**

Data Analytics | Python | SQL | Power BI | Excel

[GitHub](https://github.com/SaurabhPrajapati21)

---

*SWITCHPOINT — Turning customer data into actionable retention insights.*
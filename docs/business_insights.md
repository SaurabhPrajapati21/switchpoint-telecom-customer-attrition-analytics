# SWITCHPOINT — Business Insights & Recommendations

## 1. Executive Overview

SWITCHPOINT analyzes customer attrition patterns using the IBM Telco Customer Churn dataset. The analysis focuses on identifying customer segments with higher churn rates and understanding the factors associated with customer attrition.

The dataset contains **7,043 customers**, of whom **1,869 have churned**, resulting in an overall churn rate of **26.54%**.

The findings highlight contract type, payment method, internet service, customer tenure, and customer demographics as important areas for further retention analysis.

## 2. Key Business Insights

### 2.1 Contract Type

| Contract Type | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Month-to-month | 3,875 | 1,655 | 42.71% |
| One year | 1,473 | 166 | 11.27% |
| Two year | 1,695 | 48 | 2.83% |

**Insight:** Month-to-month customers have a substantially higher churn rate than customers on longer-term contracts.

### 2.2 Payment Method

| Payment Method | Churn Rate |
|---|---:|
| Electronic check | 45.29% |
| Mailed check | 19.11% |
| Bank transfer (automatic) | 16.71% |
| Credit card (automatic) | 15.24% |

**Insight:** Customers using electronic checks have the highest churn rate among the payment methods analyzed.

### 2.3 Internet Service

| Internet Service | Churn Rate |
|---|---:|
| Fiber optic | 41.89% |
| DSL | 18.96% |
| No internet service | 7.40% |

**Insight:** Fiber optic customers show a considerably higher churn rate than DSL customers and customers without internet service.

### 2.4 Customer Tenure

| Customer Group | Average Tenure |
|---|---:|
| Churned customers | 17.98 months |
| Retained customers | 37.57 months |

**Insight:** Customers who churned had substantially shorter average tenure. This indicates that the early customer lifecycle deserves particular attention in retention efforts.

### 2.5 Monthly Charges

| Customer Group | Average Monthly Charges |
|---|---:|
| Churned customers | $74.44 |
| Retained customers | $61.27 |

**Insight:** Churned customers had higher average monthly charges than retained customers. Pricing, perceived value, and service experience should be investigated further.

### 2.6 Customer Demographics

- Senior citizens had a churn rate of **41.68%**, compared with **23.61%** among non-senior customers.
- Customers without partners had a churn rate of **32.96%**, compared with **19.66%** among customers with partners.
- Customers without dependents had a churn rate of **32.55%**, compared with **6.52%** among customers with dependents.

**Insight:** These customer segments show different churn patterns and may benefit from further investigation and targeted retention analysis.

## 3. Business Recommendations

1. **Improve early customer retention:** Introduce onboarding support and proactive engagement during the first months of a customer's subscription.
2. **Encourage longer-term contracts:** Test suitable incentives that encourage month-to-month customers to consider one-year or two-year plans.
3. **Investigate electronic-check churn:** Understand whether payment experience, billing friction, or customer characteristics contribute to the higher churn rate.
4. **Review fiber optic customer experience:** Investigate service quality, pricing, reliability, and customer support for fiber optic customers.
5. **Review pricing and perceived value:** Examine whether higher monthly charges are associated with dissatisfaction or unexpected costs.
6. **Use customer segmentation:** Develop targeted retention strategies based on contract type, tenure, payment method, and other customer characteristics.

## 4. Conclusion

The analysis identifies an overall churn rate of **26.54%** and highlights several customer segments with elevated attrition.

Month-to-month contracts, electronic-check payments, fiber optic service, and shorter customer tenure are important areas for further investigation.

These findings can help a telecom business prioritize retention analysis and develop more targeted customer engagement strategies.

*Note: The results describe associations in the dataset. They do not establish that any individual factor directly causes customer churn.*
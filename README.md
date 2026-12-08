# Customer Churn & Retention Analytics

## Project Overview
This project analyzes customer churn in a telecommunications company using the IBM Telco Customer Churn dataset. The objective is to identify customer segments with high churn rates, understand churn patterns, estimate revenue at risk, and suggest data-driven retention strategies.

## Business Objectives
- Measure overall customer churn and retention rates.
- Identify customer segments with high churn.
- Analyze the relationship between churn, contract type, payment method, tenure, and technical support.
- Estimate monthly revenue at risk.
- Develop targeted customer retention recommendations.

## Tools & Technologies
- Python – Data cleaning, exploratory data analysis, customer segmentation.
- Pandas, NumPy – Data manipulation and analysis.
- Matplotlib, Seaborn – Data visualization.
- MySQL – SQL-based business analysis.
- Power BI – Interactive dashboard and KPI reporting.

## Project Workflow
1. Business Understanding
2. Data Collection and Understanding
3. Data Cleaning and Preparation
4. Exploratory Data Analysis (EDA)
5. Customer Segmentation
6. SQL Business Analysis
7. Power BI Dashboard
8. Business Recommendations

## Key Findings
- Overall customer churn rate: 26.54%.
- Customer retention rate: 73.46%.
- Month-to-month contract customers show a higher churn rate than long-term contract customers.
- Customers without TechSupport have a higher churn rate.
- Electronic check users show the highest churn rate among payment methods.
- New customers show higher churn compared to long-term customers.
- Segment B has the highest estimated revenue at risk among the four analyzed segments.

## Business Recommendations
- Focus on targeted retention campaigns for high-risk customer segments.
- Improve onboarding and engagement for new customers.
- Evaluate suitable TechSupport offers for customers who need additional assistance.
- Encourage suitable long-term contracts through relevant service benefits.
- Avoid blanket discounts and evaluate campaign costs before implementation.

## Project Files
- `notebooks/` – Python analysis and EDA.
- `sql/` – SQL business analysis queries.
- `powerbi/` – Power BI dashboard.
- `data/` – Raw and processed datasets.
- `analysis_findings.md` – Detailed business findings and recommendations.

## Dataset
IBM Telco Customer Churn Dataset.

## Important Note
Revenue at Risk represents the estimated monthly charges associated with churned customers. It is not actual profit loss or lifetime customer value.

The findings represent associations in the available dataset and do not establish causation.
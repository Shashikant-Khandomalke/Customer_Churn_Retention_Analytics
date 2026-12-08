CREATE DATABASE customer_churn_analysis;

USE customer_churn_analysis;

SELECT COUNT(*) 
FROM telco_churn;

SELECT
	COUNT(*) AS total_records,
    SUM(TotalCharges IS NULL) AS missing_total_charges
FROM telco_churn;

SHOW CREATE TABLE telco_churn;

SELECT COUNT(*) AS zero_tenure_customers
FROM telco_churn
WHERE tenure = 0;

CREATE TABLE telco_churn_stage LIKE telco_churn;

ALTER TABLE telco_churn_stage
MODIFY COLUMN TotalCharges VARCHAR(50);


SELECT
    COUNT(*) AS total_records,
    SUM(tenure = 0) AS zero_tenure_customers,
    SUM(TotalCharges IS NULL OR TRIM(TotalCharges) = '') AS blank_total_charges
FROM telco_churn_stage;

USE telco_churn_stage;

SELECT
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,
    SUM(Churn = 'No') AS Retained_Customers,
    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2
    ) AS Churn_Rate
FROM telco_churn_stage;

SELECT
	Contract,
    count(*) as Total_Customers,
    sum(Churn='Yes') as Churned_Customers,
    ROUND(
		SUM(Churn = 'Yes')*100.0/count(*),2
    ) as Churn_Rate
from telco_churn_stage
Group by Contract
ORDER by Churn_Rate desc;


SELECT
	PaymentMethod,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,
    ROUND(
		SUM(Churn = 'Yes')*100.0 / COUNT(*), 2
    ) AS Churn_Rate
FROM telco_churn_stage
Group by PaymentMethod
order by Churn_Rate DESC;

SELECT 
	TechSupport,
    COUNT(*) AS Total_Customers,
    ROUND(
		SUM(Churn='Yes')*100.0 / COUNT(*),2
    ) AS Churn_Rate
FROM telco_churn_stage
group by TechSupport
Order by Churn_Rate DESC;

SELECT
	COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,
    ROUND(
		SUM(Churn = 'Yes') * 100.0 / COUNT(*),2
    ) AS Churn_Rate
FROM telco_churn_stage
WHERE MonthlyCharges > 89.85
	AND tenure BETWEEN 0 AND 02
    AND Contract = 'Month-to-month'
    AND TechSupport ='No';
    
SELECT
    TechSupport,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers
FROM telco_churn_stage
WHERE MonthlyCharges > 89.85
  AND tenure BETWEEN 0 AND 12
  AND Contract = 'Month-to-month'
GROUP BY TechSupport;

select
	count(*) as Churned_Customers,
    round(sum(MonthlyCharges),2) as Revenue_at_Risk
from telco_churn_stage
where MonthlyCharges > 89.85
	and tenure between 0 and 12
    and Contract = 'Month-to-month'
    and TechSupport = 'No'
    and Churn = 'Yes';
    

SELECT
    'A' AS Segment,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2) AS Churn_Rate,
    ROUND(SUM(CASE WHEN Churn = 'Yes'
                   THEN MonthlyCharges ELSE 0 END), 2) AS Revenue_at_Risk
FROM telco_churn_stage
WHERE MonthlyCharges > 89.85
  AND tenure BETWEEN 0 AND 12
  AND Contract = 'Month-to-month'
  AND TechSupport = 'No'

UNION ALL

SELECT
    'B',
    COUNT(*),
    SUM(Churn = 'Yes'),
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2),
    ROUND(SUM(CASE WHEN Churn = 'Yes'
                   THEN MonthlyCharges ELSE 0 END), 2)
FROM telco_churn_stage
WHERE MonthlyCharges > 35.50
  AND MonthlyCharges <= 89.85
  AND tenure BETWEEN 0 AND 12
  AND Contract = 'Month-to-month'
  AND TechSupport = 'No'

UNION ALL

SELECT
    'C',
    COUNT(*),
    SUM(Churn = 'Yes'),
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2),
    ROUND(SUM(CASE WHEN Churn = 'Yes'
                   THEN MonthlyCharges ELSE 0 END), 2)
FROM telco_churn_stage
WHERE MonthlyCharges > 89.85
  AND tenure BETWEEN 13 AND 36
  AND Contract = 'Month-to-month'
  AND TechSupport = 'No'

UNION ALL

SELECT
    'D',
    COUNT(*),
    SUM(Churn = 'Yes'),
    ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2),
    ROUND(SUM(CASE WHEN Churn = 'Yes'
                   THEN MonthlyCharges ELSE 0 END), 2)
FROM telco_churn_stage
WHERE MonthlyCharges > 89.85
  AND tenure BETWEEN 0 AND 12
  AND Contract = 'Month-to-month'
  AND TechSupport = 'Yes';
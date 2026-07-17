SELECT gender
FROM customer_churn;

SELECT customer_id,
       gender,
       churn
FROM customer_churn;

SELECT monthly_charges AS monthly_fee
FROM customer_churn;

SELECT
customer_id AS id,
monthly_charges AS monthly_fee,
total_charges AS lifetime_spend
FROM customer_churn;

SELECT DISTINCT contract
FROM customer_churn;

SELECT DISTINCT payment_method
FROM customer_churn;

SELECT COUNT(DISTINCT internet_service)
FROM customer_churn;

SELECT *
FROM customer_churn
LIMIT 10;

SELECT customer_id,
       tenure
FROM customer_churn
LIMIT 20;

SELECT customer_id,
       monthly_charges
FROM customer_churn
ORDER BY monthly_charges;

SELECT customer_id,
       monthly_charges
FROM customer_churn
ORDER BY monthly_charges DESC;

SELECT customer_id,
       total_charges
FROM customer_churn
ORDER BY total_charges DESC
LIMIT 10;

SELECT customer_id,
       contract,
       tenure
FROM customer_churn
ORDER BY contract,
         tenure DESC;
--Filtering Queries

SELECT *
FROM customer_churn
WHERE churn = 'Yes';

SELECT customer_id,
       contract
FROM customer_churn
WHERE contract = 'Month-to-month';

SELECT customer_id,
       monthly_charges
FROM customer_churn
WHERE monthly_charges > 100;

SELECT customer_id,
       tenure
FROM customer_churn
WHERE tenure < 12;

SELECT customer_id,
       churn,
       contract
FROM customer_churn
WHERE churn = 'Yes'
AND contract = 'Month-to-month';

SELECT customer_id,
       monthly_charges
FROM customer_churn
WHERE monthly_charges > 80
AND tenure > 24;

SELECT customer_id,
       contract
FROM customer_churn
WHERE contract='One year'
OR contract='Two year';

SELECT customer_id,
       churn
FROM customer_churn
WHERE churn='Yes'
OR senior_citizen=1;

SELECT customer_id,
       churn
FROM customer_churn
WHERE NOT churn='Yes';

SELECT customer_id,
       contract
FROM customer_churn
WHERE NOT contract='Month-to-month';

SELECT customer_id,
       contract
FROM customer_churn
WHERE contract IN ('One year','Two year');

SELECT customer_id,
       tenure
FROM customer_churn
WHERE tenure BETWEEN 12 AND 24;

SELECT customer_id,
       monthly_charges
FROM customer_churn
WHERE monthly_charges BETWEEN 50 AND 100;

SELECT *
FROM customer_churn
WHERE gender LIKE 'M%';

SELECT contract
FROM customer_churn
WHERE contract LIKE '%year';

SELECT contract
FROM customer_churn
WHERE contract LIKE '%month%';

SELECT *
FROM customer_churn
WHERE total_charges IS NULL;

SELECT *
FROM customer_churn
WHERE total_charges IS NOT NULL;

SELECT *
FROM customer_churn
WHERE churn='Yes';

SELECT customer_id,
       tenure
FROM customer_churn
WHERE tenure<12;

SELECT customer_id,
       monthly_charges
FROM customer_churn
WHERE monthly_charges>100;


SELECT customer_id,
       contract
FROM customer_churn
WHERE churn='Yes'
AND contract='Month-to-month';


SELECT customer_id,
       contract
FROM customer_churn
WHERE contract IN ('One year','Two year');


SELECT customer_id,
       tenure
FROM customer_churn
WHERE tenure BETWEEN 12 AND 24;


SELECT *
FROM customer_churn
WHERE contract LIKE '%month%';

SELECT *
FROM customer_churn
WHERE total_charges IS NULL;


---Aggregate Fucntions...

SELECT COUNT(*) AS total_customers
FROM customer_churn;

SELECT COUNT(*) AS churned_customers
FROM customer_churn
WHERE churn = 'Yes';

SELECT COUNT(*) AS retained_customers
FROM customer_churn
WHERE churn = 'No';

SELECT SUM(total_charges) AS total_revenue
FROM customer_churn;


SELECT SUM(total_charges) AS revenue_lost
FROM customer_churn
WHERE churn = 'Yes';

SELECT AVG(monthly_charges) AS avg_monthly_charge
FROM customer_churn;

SELECT AVG(tenure) AS avg_tenure
FROM customer_churn;
--
SELECT MIN(monthly_charges) AS lowest_monthly_charge
FROM customer_churn;

SELECT MIN(tenure) AS minimum_tenure
FROM customer_churn;

SELECT MIN(tenure) AS minimum_tenure
FROM customer_churn;

SELECT MAX(monthly_charges) AS highest_monthly_charge
FROM customer_churn;

SELECT MAX(total_charges) AS highest_total_charge
FROM customer_churn;

SELECT SUM(total_charges) AS high_value_revenue
FROM customer_churn
WHERE customer_value = 'High Value';

SELECT AVG(monthly_charges) AS avg_charge_churned
FROM customer_churn
WHERE churn = 'Yes';

SELECT MAX(basic_clv) AS highest_clv
FROM customer_churn;

-- 1
SELECT COUNT(*) AS total_customers
FROM customer_churn;

-- 2
SELECT COUNT(*) AS churned_customers
FROM customer_churn
WHERE churn = 'Yes';

-- 3
SELECT SUM(total_charges) AS total_revenue
FROM customer_churn;

-- 4
SELECT SUM(total_charges) AS revenue_lost
FROM customer_churn
WHERE churn = 'Yes';

-- 5
SELECT AVG(monthly_charges) AS average_monthly_charge
FROM customer_churn;

-- 6
SELECT AVG(tenure) AS average_tenure
FROM customer_churn;

-- 7
SELECT MIN(monthly_charges) AS lowest_monthly_charge,
       MAX(monthly_charges) AS highest_monthly_charge
FROM customer_churn;

-- 8
SELECT MAX(basic_clv) AS highest_clv
FROM customer_churn;

-----GROUPBY()
SELECT contract,
       COUNT(*) AS total_customers
FROM customer_churn
GROUP BY contract;

SELECT contract,
       SUM(total_charges) AS total_revenue
FROM customer_churn
GROUP BY contract;

SELECT internet_service,
       AVG(monthly_charges) AS avg_monthly_charge
FROM customer_churn
GROUP BY internet_service;

SELECT gender,
       COUNT(*) AS total_customers
FROM customer_churn
GROUP BY gender;

SELECT customer_value,
       SUM(total_charges) AS revenue
FROM customer_churn
GROUP BY customer_value;

SELECT tenure_group,
       COUNT(*) AS customers
FROM customer_churn
GROUP BY tenure_group;

SELECT contract,
       COUNT(*) AS churned_customers
FROM customer_churn
WHERE churn = 'Yes'
GROUP BY contract;

SELECT customer_value,
       SUM(total_charges) AS revenue_lost
FROM customer_churn
WHERE churn = 'Yes'
GROUP BY customer_value;

--Having

SELECT contract,
       COUNT(*) AS total_customers
FROM customer_churn
GROUP BY contract
HAVING COUNT(*) > 2000;

SELECT customer_value,
       SUM(total_charges) AS revenue
FROM customer_churn
GROUP BY customer_value
HAVING SUM(total_charges) > 5000000;

SELECT internet_service,
       AVG(monthly_charges) AS avg_charge
FROM customer_churn
GROUP BY internet_service
HAVING AVG(monthly_charges) > 70;

SELECT tenure_group,
       COUNT(*) AS customers
FROM customer_churn
GROUP BY tenure_group
HAVING COUNT(*) > 1000;

SELECT contract,
       COUNT(*) AS churned_customers
FROM customer_churn
WHERE churn = 'Yes'
GROUP BY contract
HAVING COUNT(*) > 500;


-- 1
SELECT contract,
       COUNT(*) AS customers
FROM customer_churn
GROUP BY contract
HAVING COUNT(*) > 1000;

-- 2
SELECT customer_value,
       SUM(total_charges) AS revenue
FROM customer_churn
GROUP BY customer_value
HAVING SUM(total_charges) > 1000000;

-- 3
SELECT internet_service,
       AVG(monthly_charges) AS avg_monthly_charge
FROM customer_churn
GROUP BY internet_service
HAVING AVG(monthly_charges) > 50;

-- 4
SELECT tenure_group,
       COUNT(*) AS customers
FROM customer_churn
GROUP BY tenure_group
HAVING COUNT(*) > 1000;

-- 5
SELECT payment_method,
       SUM(total_charges) AS revenue
FROM customer_churn
GROUP BY payment_method
HAVING SUM(total_charges) > 3000000;







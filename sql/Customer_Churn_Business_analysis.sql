SELECT COUNT(*) AS total_customers
FROM customer_churn;

SELECT COUNT(*) AS churned_customers
FROM customer_churn
WHERE churn = 'Yes';

SELECT
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn;

--SUM( CASE WHEN churn='Yes' THEN 1 ELSE 0 END)
--COUNT(*) FILTER (WHERE churn='Yes')

SELECT
    contract,
    COUNT(*) AS total_customers
FROM customer_churn
GROUP BY contract;

SELECT
    contract,
    COUNT(*) AS churned_customers
FROM customer_churn
WHERE churn = 'Yes'
GROUP BY contract;

SELECT
    contract,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY contract
ORDER BY churn_rate DESC;

--BUSINESS ANALYSIS 3 : CHURN BY PAYMENT METHOD

SELECT
    payment_method,
    COUNT(*) AS total_customers
FROM customer_churn
GROUP BY payment_method;

SELECT
    payment_method,
    COUNT(*) AS churned_customers
FROM customer_churn
WHERE churn = 'Yes'
GROUP BY payment_method;

SELECT
    payment_method,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY payment_method
ORDER BY churn_rate DESC;

--Churn by Internet Service
SELECT
    internet_service,
    COUNT(*) AS total_customers
FROM customer_churn
GROUP BY internet_service;

SELECT
    internet_service,
    COUNT(*) AS churned_customers
FROM customer_churn
WHERE churn = 'Yes'
GROUP BY internet_service;

SELECT
    internet_service,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY internet_service
ORDER BY churn_rate DESC;

-- Churn by Senior Citizen
SELECT
    senior_citizen_category,
    COUNT(*) AS total_customers
FROM customer_churn
GROUP BY senior_citizen_category;

SELECT
    senior_citizen_category,
    COUNT(*) AS churned_customers
FROM customer_churn
WHERE churn = 'Yes'
GROUP BY senior_citizen_category;

SELECT
    senior_citizen_category,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY senior_citizen_category
ORDER BY churn_rate DESC;


SELECT
    gender,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY gender
ORDER BY churn_rate DESC;

SELECT
    partner,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY partner
ORDER BY churn_rate DESC;

SELECT
    dependents,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY dependents
ORDER BY churn_rate DESC;

--Tech Support churn by
SELECT
    tech_support,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY tech_support
ORDER BY churn_rate DESC;

--churn by online security

SELECT
    online_security,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY online_security
ORDER BY churn_rate DESC;



---churn by tenure

SELECT
    tenure_group,
    COUNT(*) AS customers,
    COUNT(*) FILTER (WHERE churn='Yes') AS churned,
    ROUND(
        COUNT(*) FILTER (WHERE churn='Yes')*100.0/COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY tenure_group
ORDER BY churn_rate DESC;

--Total revenue

SELECT
    SUM(total_charges) AS total_revenue
FROM customer_churn;

--lost due to churn

SELECT
    SUM(total_charges) AS revenue_lost
FROM customer_churn
WHERE churn = 'Yes';

--revnue by contract

SELECT
    contract,
    COUNT(*) AS total_customers,
    SUM(total_charges) AS total_revenue,
    ROUND(AVG(total_charges),2) AS avg_revenue_per_customer
FROM customer_churn
GROUP BY contract
ORDER BY total_revenue DESC;

--revnue by payemnt

SELECT
    payment_method,
    COUNT(*) AS total_customers,
    SUM(total_charges) AS total_revenue,
    ROUND(AVG(total_charges),2) AS avg_revenue_per_customer
FROM customer_churn
GROUP BY payment_method
ORDER BY total_revenue DESC;

--revnue by customer

SELECT
    customer_value,
    COUNT(*) AS customers,
    SUM(total_charges) AS total_revenue,
    ROUND(AVG(total_charges),2) AS avg_revenue
FROM customer_churn
GROUP BY customer_value
ORDER BY total_revenue DESC;


---revnue by life cycle

SELECT
    customer_lifecycle,
    COUNT(*) AS customers,
    SUM(total_charges) AS total_revenue,
    ROUND(AVG(total_charges),2) AS avg_revenue
FROM customer_churn
GROUP BY customer_lifecycle
ORDER BY total_revenue DESC;

--revenue by tenure group

SELECT
    tenure_group,
    COUNT(*) AS customers,
    SUM(total_charges) AS total_revenue,
    ROUND(AVG(total_charges),2) AS avg_revenue
FROM customer_churn
GROUP BY tenure_group
ORDER BY total_revenue DESC;

--revenue saved if churn drops by 5 %
SELECT
    ROUND(
        SUM(total_charges) * 0.05,
        2
    ) AS potential_revenue_saved
FROM customer_churn
WHERE churn = 'Yes';

--high value customer loss

SELECT
    customer_value,
    COUNT(*) AS churned_customers,
    SUM(total_charges) AS revenue_lost
FROM customer_churn
WHERE churn = 'Yes'
GROUP BY customer_value
ORDER BY revenue_lost DESC;

--business impact summary

SELECT
    SUM(total_charges) AS total_revenue,
    SUM(total_charges) FILTER (WHERE churn = 'Yes') AS revenue_lost,
    ROUND(
        SUM(total_charges) FILTER (WHERE churn = 'Yes') * 100.0 /
        SUM(total_charges),
        2
    ) AS revenue_loss_percentage
FROM customer_churn;

--churn by tenure group
SELECT
    tenure_group,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY tenure_group
ORDER BY churn_rate DESC;

--churn by customer value

SELECT
    customer_value,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY customer_value
ORDER BY churn_rate DESC;

--churn by customer life cycle

SELECT
    customer_lifecycle,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY customer_lifecycle
ORDER BY churn_rate DESC;

--churn by clv

SELECT
    clv_segment,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY clv_segment
ORDER BY churn_rate DESC;

--Windows Functions....

SELECT
    customer_id,
    contract,
    COUNT(*) OVER(PARTITION BY contract) AS customers_in_contract
FROM customer_churn;

SELECT
    customer_id,
    basic_clv,
    ROW_NUMBER() OVER(
        ORDER BY basic_clv DESC
    ) AS row_num
FROM customer_churn;

SELECT *
FROM
(
SELECT
customer_id,
basic_clv,
ROW_NUMBER() OVER(
ORDER BY basic_clv DESC
) AS rn
FROM customer_churn
) t
WHERE rn<=10;


SELECT
customer_id,
basic_clv,
RANK() OVER(
ORDER BY basic_clv DESC
) AS rank
FROM customer_churn;


SELECT
customer_id,
basic_clv,
DENSE_RANK() OVER(
ORDER BY basic_clv DESC
) AS dense_rank
FROM customer_churn;


SELECT
customer_id,
basic_clv,
ROW_NUMBER() OVER(
ORDER BY basic_clv DESC
) AS row_number
FROM customer_churn;



SELECT
customer_id,
basic_clv,
RANK() OVER(
ORDER BY basic_clv DESC
) AS customer_rank
FROM customer_churn;


SELECT
customer_id,
basic_clv,
DENSE_RANK() OVER(
ORDER BY basic_clv DESC
) AS dense_rank
FROM customer_churn;


SELECT *
FROM
(
SELECT
customer_id,
basic_clv,
ROW_NUMBER() OVER(
ORDER BY basic_clv DESC
) AS rn
FROM customer_churn
) ranked
WHERE rn<=10;

SELECT
    customer_id,
    contract,
    basic_clv,
    ROW_NUMBER() OVER(
        PARTITION BY contract
        ORDER BY basic_clv DESC
    ) AS contract_rank
FROM customer_churn;


SELECT
    customer_id,
    contract,
    monthly_charges,
    ROUND(
        AVG(monthly_charges)
        OVER(PARTITION BY contract),
        2
    ) AS contract_average
FROM customer_churn;



SELECT
    customer_id,
    basic_clv,
    NTILE(4)
    OVER(
        ORDER BY basic_clv DESC
    ) AS clv_quartile
FROM customer_churn;

SELECT *
FROM
(
SELECT
customer_id,
basic_clv,
NTILE(4)
OVER(
ORDER BY basic_clv DESC
) AS quartile
FROM customer_churn
) t
WHERE quartile=1;


SELECT
    customer_id,
    contract,
    basic_clv,
    ROW_NUMBER() OVER(
        PARTITION BY contract
        ORDER BY basic_clv DESC
    ) AS contract_rank
FROM customer_churn;


SELECT
    customer_id,
    contract,
    monthly_charges,
    ROUND(
        AVG(monthly_charges)
        OVER(PARTITION BY contract),
        2
    ) AS contract_average
FROM customer_churn;

SELECT
    customer_id,
    basic_clv,
    NTILE(4)
    OVER(
        ORDER BY basic_clv DESC
    ) AS clv_quartile
FROM customer_churn;


SELECT *
FROM
(
SELECT
customer_id,
basic_clv,
NTILE(4)
OVER(
ORDER BY basic_clv DESC
) AS quartile
FROM customer_churn
) ranked
WHERE quartile=1;


SELECT
    customer_id,
    basic_clv,
    LAG(basic_clv)
    OVER(
        ORDER BY basic_clv DESC
    ) AS previous_clv
FROM customer_churn;


SELECT
    customer_id,
    basic_clv,
    basic_clv -
    LAG(basic_clv)
    OVER(
        ORDER BY basic_clv DESC
    ) AS clv_difference
FROM customer_churn;


SELECT
    customer_id,
    basic_clv,
    LEAD(basic_clv)
    OVER(
        ORDER BY basic_clv DESC
    ) AS next_clv
FROM customer_churn;


SELECT
    customer_id,
    basic_clv,
    basic_clv -
    LEAD(basic_clv)
    OVER(
        ORDER BY basic_clv DESC
    ) AS difference_to_next
FROM customer_churn;


SELECT
    customer_id,
    basic_clv,

    LAG(basic_clv)
    OVER(
        ORDER BY basic_clv DESC
    ) AS previous_clv,

    LEAD(basic_clv)
    OVER(
        ORDER BY basic_clv DESC
    ) AS next_clv

FROM customer_churn;

SELECT
    customer_id,
    basic_clv,
    LAG(basic_clv)
    OVER(
        ORDER BY basic_clv DESC
    ) AS previous_clv
FROM customer_churn;


SELECT
    customer_id,
    basic_clv,
    LEAD(basic_clv)
    OVER(
        ORDER BY basic_clv DESC
    ) AS next_clv
FROM customer_churn;

SELECT
    customer_id,
    basic_clv,

    LAG(basic_clv)
    OVER(
        ORDER BY basic_clv DESC
    ) AS previous_clv,

    LEAD(basic_clv)
    OVER(
        ORDER BY basic_clv DESC
    ) AS next_clv

FROM customer_churn;

SELECT
    customer_id,
    contract,
    total_charges,
    SUM(total_charges) OVER(
        PARTITION BY contract
    ) AS contract_revenue
FROM customer_churn;


SELECT
    customer_id,
    total_charges,
    SUM(total_charges) OVER(
        ORDER BY total_charges
    ) AS running_revenue
FROM customer_churn;


SELECT
    customer_id,
    contract,
    monthly_charges,
    ROUND(
        AVG(monthly_charges) OVER(
            PARTITION BY contract
        ),
        2
    ) AS avg_contract_charge
FROM customer_churn;


SELECT
    customer_id,
    contract,
    monthly_charges,
    ROUND(
        AVG(monthly_charges) OVER(
            PARTITION BY contract
        ),
        2
    ) AS contract_average,
    ROUND(
        monthly_charges -
        AVG(monthly_charges) OVER(
            PARTITION BY contract
        ),
        2
    ) AS difference_from_average
FROM customer_churn;



----CTE


WITH churned_customers AS
(
    SELECT *
    FROM customer_churn
    WHERE churn='Yes'
)

SELECT *
FROM churned_customers;





WITH high_value AS
(
    SELECT *
    FROM customer_churn
    WHERE customer_value='High Value'
)

SELECT
customer_id,
basic_clv,
monthly_charges
FROM high_value;


WITH churned AS
(
    SELECT *
    FROM customer_churn
    WHERE churn='Yes'
)

SELECT
SUM(total_charges) AS revenue_lost
FROM churned;



WITH contract_summary AS
(
    SELECT
        contract,
        COUNT(*) AS total_customers,
        COUNT(*) FILTER(WHERE churn='Yes') AS churned_customers
    FROM customer_churn
    GROUP BY contract
)

SELECT
contract,
total_customers,
churned_customers,
ROUND(
    churned_customers*100.0/total_customers,
    2
) AS churn_rate
FROM contract_summary
ORDER BY churn_rate DESC;

----------------
WITH

churned AS
(
SELECT *
FROM customer_churn
WHERE churn='Yes'
),

high_value AS
(
SELECT *
FROM churned
WHERE customer_value='High Value'
)

SELECT
COUNT(*) AS high_value_churned
FROM high_value;

WITH churned_customers AS
(
SELECT *
FROM customer_churn
WHERE churn='Yes'
)

SELECT *
FROM churned_customers;



WITH high_value AS
(
SELECT *
FROM customer_churn
WHERE customer_value='High Value'
)

SELECT
customer_id,
basic_clv
FROM high_value;



WITH churned AS
(
SELECT *
FROM customer_churn
WHERE churn='Yes'
)

SELECT
SUM(total_charges) AS revenue_lost
FROM churned;


WITH contract_summary AS
(
SELECT
contract,
COUNT(*) AS total_customers,
COUNT(*) FILTER(WHERE churn='Yes') AS churned_customers
FROM customer_churn
GROUP BY contract
)

SELECT
contract,
total_customers,
churned_customers,
ROUND(
churned_customers*100.0/total_customers,
2
) AS churn_rate
FROM contract_summary
ORDER BY churn_rate DESC;



WITH

churned AS
(
SELECT *
FROM customer_churn
WHERE churn='Yes'
),

high_value AS
(
SELECT *
FROM churned
WHERE customer_value='High Value'
)

SELECT
COUNT(*) AS high_value_churned
FROM high_value;

--Sub queriessss

SELECT
    contract,
    total_customers,
    churned_customers,
    ROUND(
        churned_customers * 100.0 / total_customers,
        2
    ) AS churn_rate
FROM
(
    SELECT
        contract,
        COUNT(*) AS total_customers,
        COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers
    FROM customer_churn
    GROUP BY contract
) AS contract_summary
ORDER BY churn_rate DESC;



SELECT
    customer_id,
    monthly_charges
FROM customer_churn
WHERE monthly_charges >
(
    SELECT AVG(monthly_charges)
    FROM customer_churn
);


SELECT
    customer_id,
    basic_clv
FROM customer_churn
WHERE basic_clv =
(
    SELECT MAX(basic_clv)
    FROM customer_churn
);



SELECT
    customer_id,
    customer_value
FROM customer_churn
WHERE customer_value IN
(
    SELECT customer_value
    FROM customer_churn
    WHERE customer_value = 'High Value'
);



---Views...

CREATE VIEW contract_churn_summary AS
SELECT
    contract,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn='Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn='Yes')*100.0/COUNT(*),
        2
    ) AS churn_rate
FROM customer_churn
GROUP BY contract;


SELECT *
FROM contract_churn_summary;

--#2 View
CREATE VIEW revenue_summary AS
SELECT
    customer_value,
    SUM(total_charges) AS revenue,
    AVG(total_charges) AS avg_revenue
FROM customer_churn
GROUP BY customer_value;

SELECT *
FROM revenue_summary;

-- # index

CREATE INDEX idx_customer_id
ON customer_churn(customer_id);


SELECT *
FROM pg_indexes
WHERE tablename = 'customer_churn';

EXPLAIN
SELECT *
FROM customer_churn
WHERE churn = 'Yes';

EXPLAIN ANALYZE
SELECT *
FROM customer_churn
WHERE churn = 'Yes';





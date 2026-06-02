WITH customer_last_purchase AS (
	SELECT 
		customerkey,
		cleaned_name,
		orderdate,
		MAX(orderdate) OVER() AS global_last_purchase,
		ROW_NUMBER() OVER (
			PARTITION BY customerkey
		ORDER BY
			orderdate DESC
		) AS rn,
		first_purchase_date,
		cohort_year
	FROM
		cohort_analysis
),
churned_customers AS (
	SELECT
		customerkey,
		cleaned_name,
		orderdate AS last_purchase_date,
		CASE
			WHEN orderdate < global_last_purchase - INTERVAL '6 months' THEN 'Churned'
			ELSE 'Active'
		END AS customer_status,
		cohort_year
	FROM
		customer_last_purchase
	WHERE
		rn = 1
		AND first_purchase_date < global_last_purchase - INTERVAL '6 months'
)

SELECT
	cohort_year,
	customer_status,
	COUNT(customerkey) AS num_customers,
	SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year) AS total_customers,
	ROUND(COUNT(customerkey) / SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year), 2) AS status_percentage
FROM
	churned_customers
GROUP BY
	cohort_year,
	customer_status

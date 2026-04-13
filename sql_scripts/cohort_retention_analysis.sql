Create database saas_analystics;
Use saas_analystics;
select * from subscriptions;
select * from marketing_spend;
select * from users;

-- SAAS COHORT RETENTION MATRIX (CTEs + Conditional Aggregation)

with UserLifespan AS (
	-- STEP 1: Find the Cohort Month and calculate how many months they stayed
    -- COALESCE handles Active users by assuming their end_date is Today
    
    SELECT 
		user_id,
        date_format(start_date, '%Y-%m') AS cohort_month,
        TIMESTAMPDIFF(MONTH, start_date, COALESCE(end_date, CURRENT_DATE())) as month_active
	from subscriptions
),
cohortSize AS (
	-- STEP 2: Calculate the total number of users in each Cohort (Month 0)
    SELECT 
		cohort_month,
        COUNT(distinct user_id) As total_users
	FROM UserLifespan
    group by cohort_month
)

-- STEP 3: Pivot the data to create the Retention Percentages

Select
	s.cohort_month AS 'cohort Batch',
    s.total_users AS 'Total Users (Month 0)',
    
    -- Calculating Retention % for subsequent month
    round(sum(CASE WHEN u.month_active >=1 THEN 1 ELSE 0 END) / s.total_users * 100, 2) AS 'Month 1(%)',
    round(sum(CASE WHEN u.month_active >=2 THEN 1 ELSE 0 END) / s.total_users * 100, 2) AS 'Month 2(%)',
    round(sum(CASE WHEN u.month_active >=3 THEN 1 ELSE 0 END) / s.total_users * 100, 2) AS 'Month 3(%)',
    round(sum(CASE WHEN u.month_active >=6 THEN 1 ELSE 0 END) / s.total_users * 100, 2) AS 'Month 6(%)',
	round(sum(CASE WHEN u.month_active >=12 THEN 1 ELSE 0 END) / s.total_users * 100, 2) AS 'Month 12(%)'

FROM UserLifespan  u
JOIN cohortSize s ON  u.cohort_month = s.cohort_month
group by s.cohort_month , s.total_users
order by s.cohort_month;

select * from rpt_unit_economics;
select * from rpt_monthly_trend;
select * from rpt_cohort_retention

    
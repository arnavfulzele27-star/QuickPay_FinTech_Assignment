
-- Q1
SELECT status, COUNT(*) AS transaction_count
FROM cleaned_transactions
GROUP BY status;

-- Q2
SELECT merchant_name, SUM(amount_usd) AS total_captured_gmv
FROM cleaned_transactions
WHERE status = 'captured'
GROUP BY merchant_name;

-- Q3
SELECT merchant_name, SUM(amount_usd) AS total_captured_gmv
FROM cleaned_transactions
WHERE status = 'captured'
GROUP BY merchant_name
ORDER BY total_captured_gmv DESC
LIMIT 10;

-- Q4
SELECT transaction_date,
       SUM(amount_usd) AS daily_gmv,
       COUNT(*) AS successful_transaction_count
FROM cleaned_transactions
WHERE status = 'captured'
GROUP BY transaction_date;

-- Q5
SELECT merchant_name,
       SUM(CASE WHEN status='chargeback' THEN 1 ELSE 0 END)*100.0/COUNT(*) AS chargeback_ratio
FROM cleaned_transactions
GROUP BY merchant_name
HAVING chargeback_ratio > 1;

-- Q6
SELECT gateway_region,
       AVG(risk_score) AS avg_risk_score,
       COUNT(*) AS transaction_count
FROM cleaned_transactions
GROUP BY gateway_region
HAVING AVG(risk_score) > 50
AND COUNT(*) > 20;

-- Q7
SELECT user_id,
       transaction_date,
       COUNT(*) AS failed_or_chargeback_count
FROM cleaned_transactions
WHERE status IN ('failed', 'chargeback')
GROUP BY user_id, transaction_date
HAVING COUNT(*) >= 3;

-- Q8
SELECT merchant_name,
       COUNT(*) AS chargeback_count,
       COUNT(DISTINCT user_id) AS unique_affected_users,
       SUM(amount_usd) AS chargeback_amount
FROM cleaned_transactions
WHERE status='chargeback'
GROUP BY merchant_name;

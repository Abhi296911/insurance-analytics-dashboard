SELECT 
  COUNT(*) AS total_customers,
  ROUND(SUM(expenses), 2) AS total_premium,
  ROUND(AVG(expenses), 2) AS avg_premium,
  ROUND(MAX(expenses), 2) AS max_claim,
  ROUND(MIN(expenses), 2) AS min_claim
FROM insurance;
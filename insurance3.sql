SELECT region,
  COUNT(*) AS total_customers,
  ROUND(SUM(expenses), 2) AS total_premium,
  ROUND(AVG(expenses), 2) AS avg_premium
FROM insurance
GROUP BY region
ORDER BY total_premium DESC;

SELECT 
  CASE WHEN smoker = 1 THEN 'Smoker' ELSE 'Non-Smoker' END AS smoker_status,
  COUNT(*) AS total_customers,
  ROUND(AVG(expenses), 2) AS avg_claim,
  ROUND(SUM(expenses), 2) AS total_claims
FROM insurance
GROUP BY smoker;

SELECT 
  CASE 
    WHEN age < 30 THEN 'Under 30'
    WHEN age BETWEEN 30 AND 45 THEN '30-45'
    ELSE 'Above 45'
  END AS age_group,
  COUNT(*) AS customers,
  ROUND(AVG(expenses), 2) AS avg_claim,
  ROUND(SUM(expenses), 2) AS total_claims
FROM insurance
GROUP BY 
  CASE 
    WHEN age < 30 THEN 'Under 30'
    WHEN age BETWEEN 30 AND 45 THEN '30-45'
    ELSE 'Above 45'
  END
ORDER BY total_claims DESC;
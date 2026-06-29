SELECT TOP 10 
  age, sex, region,
  CASE WHEN smoker = 1 THEN 'Smoker' ELSE 'Non-Smoker' END AS smoker_status,
  ROUND(expenses, 2) AS claim_amount
FROM insurance
ORDER BY expenses DESC;
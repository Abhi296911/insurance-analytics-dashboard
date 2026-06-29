create database InsuranceDOB
use InsuranceDOB
select * from insurance

USE InsuranceDB;

-- Check duplicates
SELECT age, sex, bmi, children, smoker, region, expenses,
       COUNT(*) as duplicate_count
FROM insurance
GROUP BY age, sex, bmi, children, smoker, region, expenses
HAVING COUNT(*) > 1;

-- Check nulls
SELECT 
  SUM(CASE WHEN age IS NULL THEN 1 ELSE 0 END) AS null_age,
  SUM(CASE WHEN sex IS NULL THEN 1 ELSE 0 END) AS null_sex,
  SUM(CASE WHEN expenses IS NULL THEN 1 ELSE 0 END) AS null_expenses
FROM insurance;
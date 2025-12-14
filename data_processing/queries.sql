-- 1. Insert new employee Albert
INSERT INTO employees (name, position, join_date, years_of_experience, salary)
VALUES ('Albert', 'Engineer', '2024-01-24', 2.5, 50);

-- 2. Update Engineer salary to $85
UPDATE employees
SET salary = 85
WHERE position = 'Engineer';

-- 3. Calculate total salary for join date in 2021
SELECT SUM(salary) as total_salary_2021
FROM employees
WHERE EXTRACT(YEAR FROM join_date) = 2021;

-- 4. Top 3 employees by experience
SELECT *
FROM employees
ORDER BY years_of_experience DESC
LIMIT 3;

-- 5. Engineers with <= 3 years experience
SELECT *
FROM employees
WHERE position = 'Engineer' 
AND years_of_experience <= 3;

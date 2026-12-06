-- ============================================================
-- ADVANCED WORKFORCE & PAYROLL ANALYTICS
-- Repository: SQL-Employee-Data-Analysis
-- Database: devanshu | MySQL 8.0+
-- Run Employee_Management_Sql_Project.sql first.
-- This extension uses the existing 15-row sample dataset.
-- ============================================================

USE devanshu;

-- ------------------------------------------------------------
-- 1. DATA QUALITY CHECKS
-- ------------------------------------------------------------

-- Q51: Check duplicate employee IDs (expected: no rows).
SELECT employee_id, COUNT(*) AS record_count
FROM employees
GROUP BY employee_id
HAVING COUNT(*) > 1;

-- Q52: Check employees with missing names, city, salary or department.
SELECT *
FROM employees
WHERE employee_name IS NULL
   OR TRIM(employee_name) = ''
   OR city IS NULL
   OR TRIM(city) = ''
   OR salary IS NULL
   OR department_id IS NULL;

-- Q53: Find department IDs in employees that do not exist in departments.
SELECT e.employee_id, e.employee_name, e.department_id
FROM employees e
LEFT JOIN departments d
    ON e.department_id = d.department_id
WHERE d.department_id IS NULL;

-- ------------------------------------------------------------
-- 2. CTE-BASED BUSINESS ANALYSIS
-- ------------------------------------------------------------

-- Q54: Department payroll summary, including departments with zero employees.
WITH department_summary AS (
    SELECT
        d.department_id,
        d.department_name,
        COUNT(e.employee_id) AS employee_count,
        COALESCE(SUM(e.salary), 0) AS total_payroll,
        ROUND(AVG(e.salary), 2) AS average_salary
    FROM departments d
    LEFT JOIN employees e
        ON d.department_id = e.department_id
    GROUP BY d.department_id, d.department_name
)
SELECT *
FROM department_summary
ORDER BY total_payroll DESC;

-- Q55: Departments whose payroll share is greater than 20%.
WITH department_payroll AS (
    SELECT
        d.department_name,
        COALESCE(SUM(e.salary), 0) AS total_payroll
    FROM departments d
    LEFT JOIN employees e
        ON d.department_id = e.department_id
    GROUP BY d.department_id, d.department_name
),
company_payroll AS (
    SELECT SUM(salary) AS total_payroll
    FROM employees
)
SELECT
    dp.department_name,
    dp.total_payroll,
    ROUND(dp.total_payroll * 100.0 / cp.total_payroll, 2) AS payroll_share_pct
FROM department_payroll dp
CROSS JOIN company_payroll cp
WHERE cp.total_payroll > 0
  AND dp.total_payroll * 100.0 / cp.total_payroll > 20
ORDER BY payroll_share_pct DESC;

-- Q56: Employees earning above their own department's average salary.
WITH department_averages AS (
    SELECT department_id, AVG(salary) AS avg_department_salary
    FROM employees
    GROUP BY department_id
)
SELECT
    e.employee_name,
    d.department_name,
    e.salary,
    ROUND(da.avg_department_salary, 2) AS department_average
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
JOIN department_averages da
    ON e.department_id = da.department_id
WHERE e.salary > da.avg_department_salary
ORDER BY d.department_name, e.salary DESC;

-- Q57: Rank cities by total payroll.
WITH city_payroll AS (
    SELECT city, COUNT(*) AS employee_count, SUM(salary) AS total_payroll
    FROM employees
    GROUP BY city
)
SELECT
    city,
    employee_count,
    total_payroll,
    DENSE_RANK() OVER (ORDER BY total_payroll DESC) AS payroll_rank
FROM city_payroll;

-- Q58: Show each employee's share of total company payroll.
SELECT
    employee_name,
    city,
    salary,
    ROUND(salary * 100.0 / SUM(salary) OVER (), 2) AS company_payroll_share_pct
FROM employees
ORDER BY company_payroll_share_pct DESC;

-- Q59: Compare each employee salary with the previous salary in their department.
SELECT
    d.department_name,
    e.employee_name,
    e.salary,
    LAG(e.salary) OVER (
        PARTITION BY e.department_id
        ORDER BY e.salary
    ) AS previous_salary_in_department,
    e.salary - LAG(e.salary) OVER (
        PARTITION BY e.department_id
        ORDER BY e.salary
    ) AS salary_difference
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
ORDER BY d.department_name, e.salary;

-- Q60: Identify the highest-paid employee(s) in every city.
WITH city_salary_rank AS (
    SELECT
        employee_name,
        city,
        salary,
        DENSE_RANK() OVER (
            PARTITION BY city
            ORDER BY salary DESC
        ) AS city_salary_rank
    FROM employees
)
SELECT employee_name, city, salary
FROM city_salary_rank
WHERE city_salary_rank = 1
ORDER BY city;

-- Q61: Calculate salary-band counts and percentage of workforce.
WITH salary_bands AS (
    SELECT
        CASE
            WHEN salary >= 30000 THEN 'High'
            WHEN salary >= 20000 THEN 'Medium'
            ELSE 'Low'
        END AS salary_band
    FROM employees
)
SELECT
    salary_band,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM employees), 2) AS workforce_pct
FROM salary_bands
GROUP BY salary_band
ORDER BY FIELD(salary_band, 'High', 'Medium', 'Low');

-- ------------------------------------------------------------
-- 3. VIEWS FOR REUSABLE REPORTING
-- ------------------------------------------------------------

-- Q62: Create a reusable department KPI view.
CREATE OR REPLACE VIEW vw_department_workforce_kpis AS
SELECT
    d.department_id,
    d.department_name,
    COUNT(e.employee_id) AS employee_count,
    COALESCE(SUM(e.salary), 0) AS total_payroll,
    ROUND(AVG(e.salary), 2) AS average_salary,
    MAX(e.salary) AS highest_salary,
    MIN(e.salary) AS lowest_salary
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- Run this SELECT to inspect the view.
SELECT *
FROM vw_department_workforce_kpis
ORDER BY total_payroll DESC;

-- Q63: Create a reusable employee salary classification view.
CREATE OR REPLACE VIEW vw_employee_salary_bands AS
SELECT
    employee_id,
    employee_name,
    city,
    salary,
    CASE
        WHEN salary >= 30000 THEN 'High'
        WHEN salary >= 20000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_band
FROM employees;

-- Run this SELECT to inspect the view.
SELECT *
FROM vw_employee_salary_bands
ORDER BY salary DESC;

-- ------------------------------------------------------------
-- 4. MANAGEMENT INSIGHTS
-- ------------------------------------------------------------

-- Q64: Compare each department's average salary with company average.
SELECT
    d.department_name,
    ROUND(AVG(e.salary), 2) AS department_avg_salary,
    ROUND((SELECT AVG(salary) FROM employees), 2) AS company_avg_salary,
    ROUND(AVG(e.salary) - (SELECT AVG(salary) FROM employees), 2) AS difference_from_company_avg
FROM departments d
JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY difference_from_company_avg DESC;

-- Q65: Find cities with above-company-average employee salary.
SELECT
    city,
    COUNT(*) AS employee_count,
    ROUND(AVG(salary), 2) AS city_avg_salary
FROM employees
GROUP BY city
HAVING AVG(salary) > (SELECT AVG(salary) FROM employees)
ORDER BY city_avg_salary DESC;

-- Q66: Show the cumulative payroll by employee salary, highest first.
SELECT
    employee_name,
    salary,
    SUM(salary) OVER (
        ORDER BY salary DESC, employee_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_payroll
FROM employees
ORDER BY salary DESC, employee_id;

-- Q67: Find departments with no employees.
SELECT
    d.department_id,
    d.department_name
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;

-- Q68: Show the top two earners in each department (including ties).
WITH department_ranking AS (
    SELECT
        d.department_name,
        e.employee_name,
        e.salary,
        DENSE_RANK() OVER (
            PARTITION BY e.department_id
            ORDER BY e.salary DESC
        ) AS salary_rank
    FROM employees e
    JOIN departments d
        ON e.department_id = d.department_id
)
SELECT department_name, employee_name, salary, salary_rank
FROM department_ranking
WHERE salary_rank <= 2
ORDER BY department_name, salary_rank, employee_name;

-- ============================================================
-- END: 18 additional analysis / reporting queries (Q51-Q68)
-- Note: Q62 and Q63 create views; safe to rerun with CREATE OR REPLACE.
-- ============================================================

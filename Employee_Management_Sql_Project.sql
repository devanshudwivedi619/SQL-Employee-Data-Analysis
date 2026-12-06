# =====================================================
# EMPLOYEE AND DEPARTMENT SQL PRACTICE - 50 QUESTIONS
# Database: devanshu | Platform: MySQL 8.0+
# Easy: Q1-Q20 | Medium: Q21-Q42 | Advanced: Q43-Q50
# =====================================================

CREATE DATABASE IF NOT EXISTS devanshu;
USE devanshu;

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    city VARCHAR(50),
    salary INT,
    department_id INT
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    manager_name VARCHAR(50)
);

INSERT INTO employees VALUES
(101,'Rahul','Indore',18000,1),
(102,'Priya','Bhopal',25000,2),
(103,'Aman','Indore',30000,1),
(104,'Neha','Pune',22000,3),
(105,'Rohit','Delhi',35000,1),
(106,'Simran','Bhopal',15000,2),
(107,'Vikas','Mumbai',42000,4),
(108,'Anjali','Pune',38000,5),
(109,'Karan','Indore',28000,3),
(110,'Pooja','Delhi',32000,5),
(111,'Arjun','Bengaluru',50000,4),
(112,'Meera','Mumbai',27000,3),
(113,'Sahil','Indore',21000,1),
(114,'Isha','Bhopal',45000,5),
(115,'Dev','Pune',24000,4);

INSERT INTO departments VALUES
(1,'IT','Amit Sharma'),
(2,'HR','Neha Verma'),
(3,'Finance','Raj Malhotra'),
(4,'Sales','Karan Singh'),
(5,'Analytics','Priya Gupta'),
(6,'Operations','Rahul Jain');


# =====================================================
# LEVEL 1: EASY (Q1-Q20)
# =====================================================

# Q1: Departments table ka saara data display karo.
SELECT * FROM departments;

# Q2: Un employees ki complete details jinki salary 25,000 se zyada hai.
SELECT * FROM employees WHERE salary > 25000;

# Q3: Delhi mein rehne wale employees ki complete details.
SELECT * FROM employees WHERE city = 'Delhi';

# Q4: Un employees ka naam aur salary jinki salary 40,000 se zyada hai.
SELECT employee_name, salary FROM employees WHERE salary > 40000;

# Q5: Indore ke employees ka naam, city aur salary jinki salary 20,000 se zyada hai.
SELECT employee_name, city, salary
FROM employees
WHERE city = 'Indore' AND salary > 20000;

# Q6: Un employees ka naam aur city jo Indore ya Bhopal mein rehte hain.
SELECT employee_name, city
FROM employees
WHERE city IN ('Indore', 'Bhopal');

# Q7: Un employees ka naam aur salary jinki salary 20,000 se 40,000 ke beech hai (dono included).
SELECT employee_name, salary
FROM employees
WHERE salary BETWEEN 20000 AND 40000;

# Q8: Un employees ke naam jinke naam ka first letter A hai.
SELECT employee_name FROM employees WHERE employee_name LIKE 'A%';

# Q9: Un employees ke naam jinke naam ka first letter D hai.
SELECT employee_name FROM employees WHERE employee_name LIKE 'D%';

# Q10: Un employees ke naam jinke naam ka last letter a hai.
SELECT employee_name FROM employees WHERE employee_name LIKE '%a';

# Q11: Unique cities ki list (duplicate nahi).
SELECT DISTINCT city FROM employees;

# Q12: Un employees ki details jinki department_id NULL hai.
SELECT * FROM employees WHERE department_id IS NULL;

# Q13: Un employees ka naam aur department_id jinka department_id NULL nahi hai.
SELECT employee_name, department_id
FROM employees
WHERE department_id IS NOT NULL;

# Q14: Employees ka naam aur salary, highest se lowest order mein.
SELECT employee_name, salary FROM employees ORDER BY salary DESC;

# Q15: Top 5 highest salary wale employees ka naam aur salary.
SELECT employee_name, salary FROM employees ORDER BY salary DESC LIMIT 5;

# Q16: Total kitne employees hain.
SELECT COUNT(*) AS total_employees FROM employees;

# Q17: Average salary calculate karo.
SELECT AVG(salary) AS average_salary FROM employees;

# Q18: Sabse zyada salary find karo.
SELECT MAX(salary) AS highest_salary FROM employees;

# Q19: Sabse kam salary find karo.
SELECT MIN(salary) AS lowest_salary FROM employees;

# Q20: Sabhi employees ki total salary calculate karo.
SELECT SUM(salary) AS total_salary FROM employees;


# =====================================================
# LEVEL 2: MEDIUM (Q21-Q42)
# GROUP BY, HAVING, JOIN, UNION, Subquery, CASE WHEN
# =====================================================

# Q21: Har city mein kitne employees hain.
SELECT city, COUNT(*) AS total_employees
FROM employees
GROUP BY city;

# Q22: Har city ki total salary.
SELECT city, SUM(salary) AS total_salary
FROM employees
GROUP BY city;

# Q23: Har city ki average salary.
SELECT city, AVG(salary) AS average_salary
FROM employees
GROUP BY city;

# Q24: Un cities ka naam aur employee count jahan 2 se zyada employees hain.
SELECT city, COUNT(*) AS total_employees
FROM employees
GROUP BY city
HAVING COUNT(*) > 2;

# Q25: Un cities ka naam aur total salary jinki total salary 80,000 se zyada hai.
SELECT city, SUM(salary) AS total_salary
FROM employees
GROUP BY city
HAVING SUM(salary) > 80000;

# Q26: Employee name aur department name display karo (INNER JOIN).
SELECT e.employee_name, d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

# Q27: Sirf IT department ke employees ka naam aur salary.
SELECT e.employee_name, e.salary, d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
WHERE d.department_name = 'IT';

# Q28: Sabhi employees ka naam, salary aur department name, highest salary pehle.
SELECT e.employee_name, e.salary, d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
ORDER BY e.salary DESC;

# Q29: Employee cities aur department names ek column mein, duplicates ke saath (UNION ALL).
SELECT city AS name FROM employees
UNION ALL
SELECT department_name FROM departments;

# Q30: Employee cities aur department names ek column mein, duplicates hata ke (UNION).
SELECT city AS name FROM employees
UNION
SELECT department_name FROM departments;

# Q31: Sabhi employees aur unke department name. Department match na ho to NULL (LEFT JOIN).
SELECT e.employee_name, d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id;

# Q32: Sabhi departments aur unke employees. Employee na ho to NULL (RIGHT JOIN).
SELECT d.department_name, e.employee_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id;

# Q33: Dono tables ke saare records, match ho ya na ho (FULL OUTER JOIN equivalent).
SELECT e.employee_name, d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id
UNION
SELECT e.employee_name, d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id;

# Q34: Un employees ka naam aur salary jinki salary company average se zyada hai.
SELECT employee_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

# Q35: Sabse zyada salary wale employee ka naam aur salary.
SELECT employee_name, salary
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

# Q36: Sabse kam salary wale employee ka naam aur salary.
SELECT employee_name, salary
FROM employees
WHERE salary = (SELECT MIN(salary) FROM employees);

# Q37: Employee ka naam, salary aur salary_status:
# 30,000 ya zyada = High Salary
# 20,000 se 30,000 ke beech (30,000 se kam) = Medium Salary
# 20,000 se kam = Low Salary
SELECT employee_name, salary,
       CASE
           WHEN salary >= 30000 THEN 'High Salary'
           WHEN salary >= 20000 THEN 'Medium Salary'
           ELSE 'Low Salary'
       END AS salary_status
FROM employees;

# Q38: Q37 ka result salary ke hisaab se highest to lowest.
SELECT employee_name, salary,
       CASE
           WHEN salary >= 30000 THEN 'High Salary'
           WHEN salary >= 20000 THEN 'Medium Salary'
           ELSE 'Low Salary'
       END AS salary_status
FROM employees
ORDER BY salary DESC;

# Q39: Har salary status mein kitne employees hain.
SELECT
    CASE
        WHEN salary >= 30000 THEN 'High Salary'
        WHEN salary >= 20000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS salary_status,
    COUNT(*) AS total_employees
FROM employees
GROUP BY salary_status;

# Q40: Un departments ke naam jinki average salary company ki overall average se zyada hai.
SELECT d.department_name, AVG(e.salary) AS average_salary
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
HAVING AVG(e.salary) > (SELECT AVG(salary) FROM employees);

# Q41: Un departments ke naam jahan 3 se zyada employees kaam karte hain.
SELECT d.department_name, COUNT(e.employee_id) AS total_employees
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) > 3;

# Q42: Department-wise total salary, sirf wo jinki total salary 80,000 se zyada hai.
SELECT d.department_name, SUM(e.salary) AS total_salary
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
HAVING SUM(e.salary) > 80000;


# =====================================================
# LEVEL 3: ADVANCED (Q43-Q50)
# Nth Highest Salary + Window Functions (MySQL 8.0+)
# =====================================================

# Q43: Second-highest salary wale employee (nested subquery method).
SELECT employee_name, salary
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
    WHERE salary < (SELECT MAX(salary) FROM employees)
);

# Q44: Second-highest salary wale employee (LIMIT OFFSET method).
SELECT employee_name, salary
FROM employees
WHERE salary = (
    SELECT DISTINCT salary
    FROM employees
    ORDER BY salary DESC
    LIMIT 1 OFFSET 1
);

# Q45: Third-highest salary wale employee.
SELECT employee_name, salary
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
    WHERE salary < (
        SELECT MAX(salary)
        FROM employees
        WHERE salary < (SELECT MAX(salary) FROM employees)
    )
);

# Q46: Har employee ko salary (highest se lowest) ke basis par ROW_NUMBER() assign karo.
SELECT employee_name, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM employees;

# Q47: Har employee ki salary ke basis par RANK() nikalo.
SELECT employee_name, salary,
       RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;

# Q48: Har employee ki salary ke basis par DENSE_RANK() nikalo.
SELECT employee_name, salary,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_salary_rank
FROM employees;

# Q49: Har department ka sabse zyada salary wala employee (department name ke saath).
SELECT department_name, employee_name, salary
FROM (
    SELECT d.department_name, e.employee_name, e.salary,
           ROW_NUMBER() OVER (PARTITION BY e.department_id ORDER BY e.salary DESC) AS rn
    FROM employees e
    INNER JOIN departments d
    ON e.department_id = d.department_id
) t
WHERE rn = 1;

# Q50: DENSE_RANK() se second-highest salary wale employee ka naam aur salary.
SELECT employee_name, salary
FROM (
    SELECT employee_name, salary,
           DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
    FROM employees
) t
WHERE rnk = 2;

# =====================================================
# END OF 50 QUESTIONS
# =====================================================
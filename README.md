# 📊 SQL Employee Data Analysis

A business-focused SQL project analyzing employee and department data to uncover salary trends, workforce distribution, and department-level insights using MySQL. The project demonstrates practical data querying, analysis, and reporting to support data-driven business decisions.

![MySQL](https://img.shields.io/badge/Database-MySQL%208.0%2B-blue)
![Questions](https://img.shields.io/badge/Questions-50-green)
![Level](https://img.shields.io/badge/Level-Easy%20to%20Advanced-orange)

---

## 📌 Table of Contents

- [Business Problem](#-business-problem)
- [Objectives](#-objectives)
- [Dataset and Schema](#-dataset-and-schema)
- [Business Questions Answered](#-business-questions-answered)
- [Key Findings](#-key-findings)
- [Business Recommendations](#-business-recommendations)
- [SQL Skills Demonstrated](#-sql-skills-demonstrated)
- [Sample Output](#-sample-output)
- [How to Run](#-how-to-run)
- [Project Structure](#-project-structure)
- [Author](#-author)

---

## 🏢 Business Problem

A growing company wants a clear picture of its workforce. HR and management need answers to questions such as:

- How is the payroll distributed across departments and cities?
- Which departments are paid above the company average?
- Where is the workforce concentrated, and where are the gaps?
- Who are the top earners, and how are salaries spread across pay bands?

This project answers these questions directly from the company database using SQL.

---

## 🎯 Objectives

- Understand **salary trends** across employees, cities and departments
- Measure **workforce distribution** by city and department
- Identify **department-level insights**, such as payroll share and average pay
- Segment employees into salary bands (High, Medium, Low)
- Rank employees and find top earners using window functions

---

## 🗄️ Dataset and Schema

The database `devanshu` holds **15 employees** across **6 cities** and **6 departments**.

### `employees`

| Column | Type | Description |
|--------|------|-------------|
| employee_id | INT (PK) | Unique employee ID |
| employee_name | VARCHAR(50) | Employee name |
| city | VARCHAR(50) | City of residence |
| salary | INT | Employee salary (₹) |
| department_id | INT | Links to `departments` |

### `departments`

| Column | Type | Description |
|--------|------|-------------|
| department_id | INT (PK) | Unique department ID |
| department_name | VARCHAR(50) | Department name |
| manager_name | VARCHAR(50) | Department manager |

### Relationship

```
departments (1) ────────< (many) employees
 department_id                    department_id
```

> Operations has no employees. This is intentional, so that `RIGHT JOIN` and `FULL OUTER JOIN` questions show NULL values.

---

## ❓ Business Questions Answered

The 50 queries are arranged by difficulty and grouped by the business question they answer.

| Business Question | SQL Technique | Questions |
|-------------------|---------------|-----------|
| Who earns above a given amount, or lives in a given city? | WHERE, AND, IN, BETWEEN, LIKE | Q1 – Q10 |
| Which cities do employees come from? Who has no department? | DISTINCT, IS NULL | Q11 – Q13 |
| Who are the top earners? What are the total, average, highest and lowest salaries? | ORDER BY, LIMIT, aggregates | Q14 – Q20 |
| How are employees and payroll distributed across cities? | GROUP BY, HAVING | Q21 – Q25 |
| Which employee belongs to which department? Which departments are empty? | INNER, LEFT, RIGHT, FULL OUTER JOIN | Q26 – Q28, Q31 – Q33 |
| What are all cities and departments in one list? | UNION, UNION ALL | Q29 – Q30 |
| Who earns above or below the company average? | Subqueries | Q34 – Q36 |
| How many employees fall in each salary band? | CASE WHEN | Q37 – Q39 |
| Which departments pay above average, have the biggest teams or the largest payroll? | JOIN, GROUP BY, HAVING, subquery | Q40 – Q42 |
| Who earns the second or third highest salary? | Nested subqueries, LIMIT OFFSET | Q43 – Q45 |
| How do employees rank by salary? Who is the top earner in each department? | ROW_NUMBER, RANK, DENSE_RANK, PARTITION BY | Q46 – Q50 |

Salary bands used in the CASE WHEN analysis:

| Band | Rule |
|------|------|
| High Salary | 30,000 or more |
| Medium Salary | 20,000 to below 30,000 |
| Low Salary | below 20,000 |

---

## 🔍 Key Findings

**Company overview**
- The company has **15 employees** and a total payroll of **₹4,52,000**.
- The average salary is about **₹30,133**, with salaries ranging from **₹15,000 (Simran, HR)** to **₹50,000 (Arjun, Sales)**.
- The second highest salary is **₹45,000 (Isha, Analytics)** and the third highest is **₹42,000 (Vikas, Sales)**.

**Department insights**

| Department | Employees | Total Salary (₹) | Average Salary (₹) |
|------------|-----------|------------------|--------------------|
| Sales | 3 | 1,16,000 | 38,667 |
| Analytics | 3 | 1,15,000 | 38,333 |
| IT | 4 | 1,04,000 | 26,000 |
| Finance | 3 | 77,000 | 25,667 |
| HR | 2 | 40,000 | 20,000 |
| Operations | 0 | 0 | none |

- **Sales and Analytics** are the only departments above the company average salary. Together they hold 6 of 15 employees (40%) but about **51% of the total payroll**.
- **IT** is the largest team (4 employees) and the only department with more than 3, yet its average salary is below the company average.
- **HR** has the lowest average salary (₹20,000).
- **Operations** has no employees assigned.

**Workforce distribution by city**

| City | Employees | Total Salary (₹) | Average Salary (₹) |
|------|-----------|------------------|--------------------|
| Indore | 4 | 97,000 | 24,250 |
| Bhopal | 3 | 85,000 | 28,333 |
| Pune | 3 | 84,000 | 28,000 |
| Mumbai | 2 | 69,000 | 34,500 |
| Delhi | 2 | 67,000 | 33,500 |
| Bengaluru | 1 | 50,000 | 50,000 |

- **Indore** has the largest headcount (4) but the lowest average salary of all cities.
- Indore, Bhopal and Pune each cross a total salary of ₹80,000.

**Salary bands**
- **7** employees are in the High band, **6** in the Medium band and **2** in the Low band.

---

## 💡 Business Recommendations

These suggestions are based on the sample data and are meant to show how SQL results turn into decisions.

1. **Review pay parity in HR and IT.** Their average salaries (₹20,000 and ₹26,000) sit below the company average of about ₹30,133. A salary benchmarking exercise would show whether this is a market gap.
2. **Plan for the 2 employees in the Low band.** They earn below ₹20,000 and may be at higher risk of attrition.
3. **Act on the empty Operations department.** Either assign staff or reconsider the department structure.
4. **Watch payroll concentration.** About half of the payroll sits in two departments, so changes there have the biggest budget impact.

---

## 🧠 SQL Skills Demonstrated

- Filtering and sorting: `WHERE`, `AND`, `IN`, `BETWEEN`, `LIKE`, `IS NULL`, `ORDER BY`, `LIMIT`
- Aggregation: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING`
- Combining data: `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, FULL OUTER JOIN equivalent, `UNION`, `UNION ALL`
- Subqueries: single-value and nested
- Conditional logic with `CASE WHEN`
- Nth highest salary using nested subqueries and `LIMIT OFFSET`
- Window functions: `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()` with `PARTITION BY`

---

## 🖼️ Sample Output

Each image below shows the query and its result for one concept. Question numbers refer to the SQL file.

### 🗃️ Database Tables

**Employees table**

![Employees table](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/employees_table.png)

**Departments table**

![Departments table](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/departments_table.png)

---

### 🟢 Easy Level

**Q2 – WHERE: employees with salary above 25,000**

![WHERE filter](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/employees_filter.png)

**Q5 – WHERE with AND: Indore employees earning above 20,000**

![WHERE AND](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/where_and.png)

**Q6 – IN: employees from Indore or Bhopal**

![IN operator](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/in_operator.png)

**Q7 – BETWEEN: salary from 20,000 to 40,000**

![BETWEEN](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/between.png)

**Q8 – LIKE: names starting with A**

![LIKE](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/like.png)

**Q11 – DISTINCT: unique cities**

![DISTINCT](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/distinct.png)

**Q13 – IS NOT NULL: employees with a department**

![IS NOT NULL](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/is_not_null.png)

**Q15 – ORDER BY and LIMIT: top 5 highest paid employees**

![ORDER BY LIMIT](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/order_by_limit.png)

**Q17 – Aggregate function: average salary**

![AVG](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/aggregate_avg.png)

---

### 🟠 Medium Level

**Q21 – GROUP BY: employees in each city**

![GROUP BY](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/group_by.png)

**Q24 – HAVING: cities with more than 2 employees**

![HAVING](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/having.png)

**Q26 – INNER JOIN: employee with department name**

![INNER JOIN](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/inner_join.png)

**Q28 – INNER JOIN with ORDER BY: highest salary first**

![JOIN with ORDER BY](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/join_output.png)

**Q31 – LEFT JOIN: all employees with their department**

![LEFT JOIN](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/left_join.png)

**Q32 – RIGHT JOIN: all departments with their employees (Operations shows NULL)**

![RIGHT JOIN](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/right_join.png)

**Q33 – FULL OUTER JOIN equivalent using LEFT JOIN, RIGHT JOIN and UNION**

![FULL OUTER JOIN](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/full_outer_join.png)

**Q30 – UNION: cities and department names in one column**

![UNION](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/union.png)

**Q34 – Subquery: employees earning above the company average**

![Subquery](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/subquery.png)

**Q37 – CASE WHEN: salary status of each employee**

![CASE WHEN](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/case_when_output.png)

**Q39 – CASE WHEN with GROUP BY: employee count per salary status**

![CASE WHEN count](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/case_count_output.png)

**Q40 – JOIN with HAVING and subquery: departments above the company average salary**

![Department JOIN HAVING](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/dept_join_having.png)

---

### 🔴 Advanced Level

**Q43 – Second highest salary using nested subqueries**

![Second highest salary](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/second_highest.png)

**Q46 – ROW_NUMBER(): row number by salary**

![ROW_NUMBER](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/row_number.png)

**Q47 – RANK(): rank by salary**

![RANK](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/rank.png)

**Q48 – DENSE_RANK(): dense rank by salary**

![DENSE_RANK](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/dense_rank_output.png)

**Q49 – ROW_NUMBER() with PARTITION BY: top earner in each department**

![Top earner per department](https://raw.githubusercontent.com/devanshudwivedi619/SQL-Employee-Data-Analysis/main/screenshots/dept_top_earner_output.png)

---

## ▶️ How to Run

**Requirements:** MySQL 8.0 or higher and MySQL Workbench (or any MySQL client). Window functions in Q46 – Q50 need version 8.0+.

1. Clone the repository:
   ```bash
   git clone https://github.com/devanshudwivedi619/SQL-Employee-Data-Analysis.git
   ```
2. Open **MySQL Workbench** and connect to your server.
3. Open `Employee_Management_Sql_Project.sql` using **File → Open SQL Script**.
4. Run the whole script with **Ctrl + Shift + Enter**, or a single query with **Ctrl + Enter**.

> ⚠️ The script starts with `DROP TABLE IF EXISTS`, so it deletes and recreates the `employees` and `departments` tables each time you run it. Do not run it on a database that holds important data.

Check your MySQL version with:

```sql
SELECT VERSION();
```

---

## 📁 Project Structure

```
SQL-Employee-Data-Analysis/
│
├── Employee_Management_Sql_Project.sql   # Tables, sample data and 50 queries
├── README.md                             # Project documentation
└── screenshots/                          # Sample output images used in this README
```

---

## 🚀 Possible Extensions

- Add a `FOREIGN KEY` from `employees.department_id` to `departments.department_id`
- Add more data with duplicate salaries to see the difference between `RANK()` and `DENSE_RANK()`
- Add self-join questions (for example, an employee-manager hierarchy)
- Add views and stored procedures

---

## 👤 Author

**Devanshu Dwivedi**
GitHub: [@devanshudwivedi619](https://github.com/devanshudwivedi619)

---

⭐ If this project helped you practise SQL, consider giving the repository a star.

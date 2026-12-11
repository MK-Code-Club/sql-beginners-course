<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0f2027,50:2c5364,100:00b4d8&height=220&section=header&text=SQL%20Course&fontSize=70&fontColor=ffffff&animation=fadeIn&fontAlignY=35&desc=MK%20Code%20Club&descSize=22&descAlignY=57" width="100%" alt="SQL Course by MK Code Club"/>

<a href="https://www.youtube.com/@MKCodeClub">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=22&duration=3000&pause=800&color=00B4D8&center=true&vCenter=true&width=600&lines=SELECT+*+FROM+knowledge%3B;Learn+SQL+one+query+at+a+time;Create+%E2%86%92+Insert+%E2%86%92+Filter+%E2%86%92+Group;Watch%2C+type%2C+run%2C+repeat!" alt="Typing animation"/>
</a>

<br/>

[![YouTube](https://img.shields.io/badge/YouTube-MK%20Code%20Club-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@MKCodeClub)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Level](https://img.shields.io/badge/Level-Beginner-2ea44f?style=for-the-badge)

</div>

---

## 👋 Welcome

This repository holds the SQL commands demonstrated in the **SQL course on [MK Code Club](https://www.youtube.com/@MKCodeClub)**. Watch the lesson, then run the queries yourself.

## 🗺️ Course Roadmap

| # | Topic | What you learn |
|:-:|---|---|
| 1 | 🏗️ Create Tables | `CREATE TABLE`, primary key, foreign key, `UNIQUE` |
| 2 | 📥 Insert | `INSERT INTO` |
| 3 | 🔍 Select | `SELECT *` |
| 4 | 🎯 Filter Data | `WHERE`, `>`, `!=`, `=`, `OR`, `NOT` |
| 5 | ✨ Special Filters | `IN`, `BETWEEN`, `LIKE` |
| 6 | 🧩 Distinct | `DISTINCT` |
| 7 | 📊 Sorting | `ORDER BY`, `LIMIT` |
| 8 | ✏️ Update | `UPDATE ... SET` |
| 9 | 🗑️ Delete | `DELETE`, `TRUNCATE`, `DROP` |
| 10 | 🧮 Aggregate Functions | `COUNT`, `SUM`, `AVG`, `MAX`, `MIN` |
| 11 | 📦 Group By | `GROUP BY`, `HAVING` |


## 📚 Lessons

Click a lesson to expand it.

<details>
<summary><b>1️⃣ Create Tables</b></summary>

```sql
CREATE TABLE Department (
  dept_id INT PRIMARY KEY,
  dept_name VARCHAR(50),
  dept_location VARCHAR(50)
);

CREATE TABLE Employee (
  emp_id INT PRIMARY KEY,
  emp_name VARCHAR(50),
  email VARCHAR(100) UNIQUE,
  salary INT,
  dept_id INT,
  FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);
```
</details>

<details>
<summary><b>2️⃣ Insert Data</b></summary>

```sql
INSERT INTO Department (dept_id, dept_name, dept_location) VALUES
  (1, 'Finance', 'Kovai'),
  (2, 'IT', 'Chennai'),
  (3, 'HR', 'Nellai'),
  (4, 'Marketing', 'Madurai');

INSERT INTO Employee (emp_id, emp_name, email, salary, dept_id) VALUES
  (1,  'Henry',  'henry@gmail.com',  45000, 1),
  (2,  'John',   'john@gmail.com',   55000, 2),
  (3,  'Ada',    'ada@gmail.com',    35000, 3),
  (4,  'Arthur', 'arthur@gmail.com', 60000, 1),
  (5,  'Finn',   'finn@gmail.com',   40000, 2),
  (6,  'Grace',  'grace@gmail.com',  75000, 3),
  (7,  'Polly',  'polly@gmail.com',  50000, 4),
  (8,  'Alfie',  'alfie@gmail.com',  65000, 1),
  (9,  'Kimber', 'kimber@gmail.com', 30000, 4),
  (10, 'Thomas', 'thomas@gmail.com', 85000, 2);
```
</details>

<details>
<summary><b>3️⃣ Select</b></summary>

```sql
SELECT * FROM Department;
SELECT * FROM Employee;
```
</details>

<details>
<summary><b>4️⃣ Filter Data</b></summary>

```sql
-- Comparison operators
SELECT * FROM Employee WHERE salary > 50000;
SELECT emp_name FROM Employee WHERE salary != 85000;
SELECT * FROM Employee WHERE dept_id = 1;

-- Logical operators
SELECT * FROM Employee WHERE salary > 50000 OR dept_id = 2;
SELECT * FROM Employee WHERE NOT salary > 50000;
```
</details>

<details>
<summary><b>5️⃣ Special Filters</b></summary>

```sql
SELECT * FROM Employee WHERE dept_id IN (1, 2);
SELECT * FROM Employee WHERE salary BETWEEN 40000 AND 50000;
SELECT * FROM Employee WHERE emp_name LIKE '_e_ry';  -- matches Henry
```

💡 `_` stands for exactly one character. `BETWEEN` includes both end values.
</details>

<details>
<summary><b>6️⃣ Distinct</b></summary>

```sql
SELECT DISTINCT dept_id FROM Employee;
```
</details>

<details>
<summary><b>7️⃣ Sorting</b></summary>

```sql
SELECT * FROM Employee ORDER BY dept_id, salary ASC;
SELECT * FROM Employee ORDER BY salary DESC LIMIT 3;  -- top 3 salaries
```
</details>

<details>
<summary><b>8️⃣ Update</b></summary>

```sql
UPDATE Employee SET salary = 31000 WHERE emp_name = 'Kimber';
```

⚠️ Without `WHERE`, every row gets updated.
</details>

<details>
<summary><b>9️⃣ Delete</b></summary>

```sql
DELETE FROM Employee WHERE emp_name = 'Ada';
DELETE FROM Employee WHERE dept_id = 1;
TRUNCATE TABLE Employee;
-- DROP TABLE Employee;
```

| Command | What it removes |
|---|---|
| `DELETE` | Selected rows (all rows if there is no `WHERE`) |
| `TRUNCATE` | All rows, keeps the table |
| `DROP` | The whole table, structure included |
</details>

<details>
<summary><b>🔟 Aggregate Functions</b></summary>

```sql
SELECT COUNT(*)    AS total_no_of_employees FROM Employee;
SELECT SUM(salary) AS total_salary          FROM Employee;
SELECT AVG(salary) AS average_salary        FROM Employee;
SELECT MAX(salary) AS max_salary            FROM Employee;
SELECT MIN(salary) AS min_salary            FROM Employee;
```
</details>

<details>
<summary><b>1️⃣1️⃣ Group By</b></summary>

```sql
SELECT SUM(salary) FROM Employee GROUP BY dept_id;
SELECT dept_id, SUM(salary) FROM Employee GROUP BY dept_id;

SELECT dept_id, SUM(salary) FROM Employee
GROUP BY dept_id
HAVING SUM(salary) > 100000;

SELECT dept_id, SUM(salary) AS total_salary FROM Employee
WHERE dept_id = 1
GROUP BY dept_id
HAVING total_salary > 100000;
```

💡 `WHERE` filters rows before grouping. `HAVING` filters groups after.
</details>

## 🏆 Practice Challenges

- [ ] Find all employees in the IT department earning more than 50000
- [ ] List the 2 lowest paid employees
- [ ] Count the employees in each department
- [ ] Find departments whose average salary is above 50000

## ⭐ Support

If this course helped you:

- ▶️ **Subscribe** to [MK Code Club](https://www.youtube.com/@MKCodeClub)
- ⭐ **Star** this repository
- 📢 **Share** it with a friend who is learning SQL

<div align="center">

**Happy Querying! 💻**

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:00b4d8,50:2c5364,100:0f2027&height=120&section=footer" width="100%" alt=""/>

</div>

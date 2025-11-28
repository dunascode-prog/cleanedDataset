-- WHERE CLAUSE

SELECT *
FROM employee_salary
WHERE salary <= 50000
;

SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'
OR NOT gender = 'Female'
;

-- LIKE STATEMENT
-- % and _
SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a___%'
;

SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender 
;

SELECT occupation, salary
FROM employee_salary
GROUP BY occupation, salary
;

SELECT gender, AVG(age), MAX(age), COUNT(age)
FROM employee_demographics
GROUP BY gender
;

-- YOU'D NOT WANT TO USE INDEXES TO REPRESENT THE COLUMNS
SELECT *
FROM employee_demographics
ORDER BY age,gender
;

SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40
;

SELECT occupation, AVG(salary)
FROM employee_salary
WHERE occupation LIKE '%Manager'
GROUP BY occupation
HAVING AVG(salary) > 50000
;

-- THE LIMIT IF YOU HAVE TWO ARGUEMENT IS SAYING THAT YOU ARE PICKING THE SECOND ROW AND THE ONE AFTER IT
SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 2, 1
;

-- ALIASING
SELECT gender, AVG(age) as avg_age
FROM employee_demographics
GROUP BY gender
HAVING avg_age > 40 
;
-- JOINS
SELECT *
FROM employee_salary
;

SELECT dem.employee_id, age, occupation
FROM employee_demographics dem
INNER JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
;

-- OUTER JOINS(LEFT OR RIGHT)
SELECT *
FROM employee_demographics dem
RIGHT JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
;

-- SELF JOIN
SELECT emp1.employee_id emp1_santa,
	emp1.first_name first_name_santa,
	emp1.last_name last_name_santa,
	emp2.employee_id emp2_santa,
	emp2.first_name first_name_santa,
	emp2.last_name last_name_santa
FROM employee_salary emp1
JOIN employee_salary emp2
	ON emp1.employee_id + 1 = emp2.employee_id
;

-- MULTIPLE JOINS
SELECT *
FROM employee_demographics dem 
INNER JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
INNER JOIN parks_departments parks
	ON sal.dept_id = parks.department_id
;

SELECT first_name, last_name, 'Old Man' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Male'
UNION
SELECT first_name, last_name, 'Highly Paid Employee' AS Label
FROM employee_salary
WHERE salary > 70000
UNION
SELECT first_name, last_name, 'Old Lady' AS Label
FROM employee_demographics
WHERE age > 40 and gender = 'Female'
ORDER BY first_name, last_name
;
-- String Functions

SELECT LENGTH('SKYFALL');

SELECT first_name, LENGTH(first_name)
FROM employee_demographics
ORDER BY 2;

SELECT first_name, UPPER(first_name)
FROM employee_demographics
ORDER BY 2;

SELECT first_name, LEFT(first_name, 4), RIGHT(first_name, 2), birth_date, SUBSTRING(birth_date, 6, 2)
FROM employee_demographics;

SELECT first_name, REPLACE(first_name,'a', 'z')
FROM employee_demographics;

SELECT LOCATE('x', 'Alexander');

SELECT first_name, LOCATE('An', first_name)
FROM employee_demographics;

SELECT first_name, last_name,
CONCAT(first_name, " ",last_name)
FROM employee_demographics;

SELECT first_name, last_name, age,
CASE 
	WHEN age <= 30 THEN 'youngst'
    WHEN age >= 50 THEN 'Old Human'
    WHEN age BETWEEN 31 and 50 THEN 'Old'
END AS Age_Bracket
FROM employee_demographics;    

-- Pay Increase and Bonus

SELECT CONCAT(first_name, " ", last_name) AS 'Full_name', salary,
CASE
	WHEN salary < 50000 THEN salary + (salary * 0.05)
    WHEN salary > 50000 THEN salary + (salary * 1.05)
END AS new_salary
FROM employee_salary;

SELECT CONCAT(first_name, " ", last_name) AS 'Full_name', salary,
CASE
	when dept_id = 6 THEN salary * 1.06
END As Finance_dept
FROM employee_salary;

-- subQueries
SELECT *
FROM employee_demographics
WHERE employee_id IN 
			(SELECT employee_id
				FROM employee_salary
				WHERE dept_id = 1);

SELECT first_name, salary,
(SELECT AVG(salary)
FROM employee_salary)
From employee_salary;

SELECT gender, AVG(MAX(age)),(
SELECT gender, AVG(age), MAX(age) SUM(age), COUNT(age)
FROM employee_demographics
GROUP BY gender)
GROUP BY gender



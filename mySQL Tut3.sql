SELECT dem.first_name, dem.last_name, gender, AVG(salary) OVER(PARTITION BY gender) 
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id;
    
SELECT dem.first_name, dem.last_name, gender, AVG(salary)  
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY dem.first_name, dem.last_name, gender;

SELECT gender, AVG(salary) over(partition by gender)
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id;

SELECT dem.first_name, dem.last_name, gender, SUM(salary) OVER(PARTITION BY gender ORDER BY dem.employee_id) AS Rolling_total 
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id;
    
SELECT dem.first_name, dem.last_name, gender, salary,
ROW_NUMBER() OVER(PARTITION BY gender ORDER BY salary DESC) as row_num,
RANK() OVER(PARTITION BY gender ORDER BY salary DESC) as rank_num,
DENSE_RANK() OVER(PARTITION BY gender ORDER BY salary DESC) dense_rank_num
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id;
    
-- CTE (Common Table Expression)
WITH CTE_Example2 AS 
(
SELECT employee_id, salary
FROM employee_salary
WHERE salary > 50000
),
CTE_Example3 AS
(
	SELECT employee_id, gender, birth_date
    FROM employee_demographics
    WHERE birth_date > '1985-01-01'
)
SELECT *
FROM CTE_Example2
JOIN CTE_Example3
	ON CTE_Example2.employee_id = CTE_Example3.employee_id;
    
WITH CTE_EXAMPLE(Gender, avgSalary, minSalary, maxSalary, No_of_employees) As
(
SELECT gender, AVG(salary), MAX(salary), MIN(salary), COUNT(salary)
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP by gender
)
SELECT *
FROM CTE_EXAMPLE;

-- Temporary Table
CREATE TEMPORARY TABLE salary_over_50k
SELECT *
FROM employee_salary
WHERE salary >= 5000;

SELECT * 
FROM salary_over_50k;

-- STORED PROCEEDURES

DELIMITER $$
CREATE PROCEDURE large_salaries5()
BEGIN
	SELECT *
	FROM employee_salary
	WHERE occupation LIKE '%Manager';
	SELECT *
	FROM employee_salary
	WHERE salary >= 10000;
END $$
DELIMITER ;

CALL large_salaries5();

DELIMITER $$
CREATE PROCEDURE get_salaries1(needed_ID INT)
BEGIN
	SELECT salary
    FROM employee_salary
    WHERE employee_id = needed_ID;
END $$

DELIMITER ;
CALL get_salaries1(1)

-- Triggers and Event
DELIMITER $$
CREATE TRIGGER employee_insertion
	AFTER INSERT ON employee_salary
    FOR EACH ROW 
BEGIN
	INSERT employee_demographics (employee_id, first_name, last_name)
    VALUES (NEW.employee_id, NEW.first_name, NEW.last_name);
END $$
DELIMITER ;

INSERT employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES(13, 'Jean Ruller', 'catee', 'Entertainment CEO', 120000, NULL, '1976-05-12');

SELECT *
FROM employee_demographics;
SELECT * 
from parks_and_recreation.employee_demographics;

SELECT first_name, 
last_name, 
birth_date,
age,
age+10,
(age+10)*12
from parks_and_recreation.employee_demographics;

#PEMDAS order of calculations in mySQL DBMS

SELECT DISTINCT first_name
from parks_and_recreation.employee_demographics;

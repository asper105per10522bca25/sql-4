
-- --------------------9-03
Create table numberDatatype(
noOfStudent tinyint,
studentsInOrganisation mediumint,
populationOfCountry int,
mobileNumber bigint,
cgpa float,
latitude double,
upiLimit decimal(8,2),
accountBlocked boolean,
bitExample bit(3)
);
drop table numberdatatype;
select * from numberDatatype;
describe numberDatatype;
insert into numberDatatype values
(55,1500,1400000000, 9876543211, 9.2,9.23455678,99999.99,0,1); 



create table dateDataType(
id int,
birthDate date,
appointment datetime,
busTime time,
joiningYear year,
createdAt timestamp default current_timestamp,
primary key(id)
);
select * from dateDataType;
insert into dateDataType (id,birthDate, appointment,busTime, joiningYear)values
(1,'2005-10-21','2026-03-09 12:00:00 ','20:30:00', '2026');



-- --------------------10

-- conditions rules 
select * from employee;
if (salary > 5000){
}
 else {
 }
 if(salary > 50000 ? 'senior emp', 'jr employee')
 
 if sal> 50k -> sr
 if sal -> 1lk -> management
 if sal <50k -> jr emp
 
 if (sal > 50k) {} 
 else if (sal > 1lk) {}
 else if (salary <50) {}

case 












SELECT name, salary, IF(salary > 59000, 'High', 'Low') AS salary_level 
FROM employee;
SELECT name, age, IF(age > 40, 'sr', 'jr') AS age_group 
FROM employee;


-- CASE
SELECT name, salary,
  CASE 
    WHEN salary > 70000 THEN 'Chief'
    WHEN salary > 60000 THEN 'Manager'
	WHEN salary > 50000 THEN 'Sr employee'
    ELSE 'jr employee'
  END AS salary_grade
FROM employee;

-- Handling NULLs

-- IFNULL (MySQL)
SELECT name,salary, IFNULL(salary, 0) FROM employee;
-- COALESCE (returns first non-null expression)
SELECT COALESCE(salary, 0) FROM employees;

-- Average salary by department
SELECT department,  AVG(salary) 
FROM employee 
GROUP BY department;

SELECT designation,  AVG(salary) 
FROM employee 
GROUP BY designation having AVG(salary) > 50000;

-- max salary earned per department

-- Departments with average salary > 8000
SELECT department_id, AVG(salary)
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 8000;











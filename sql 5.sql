
-- ---------6
-- find maximum salary without using aggregate function
select name,salary from employee order by salary desc limit 1;
select name,salary from employee order by salary asc limit 1;

-- find top 3 earning people
select name, salary from employee order by salary desc limit 3;
-- find least 3 earning people
select name, salary from employee order by salary asc limit 3;
-- subquery => query within another query


select * from employee;
set sql_safe_updates = 0;
update employee set salary = 60000 where empId = 3;


--  subquery
select name, salary from employee where
 salary > (select salary from employee where name =  'emp 3');
 
 
select * from users;
insert into users values ('name5',543210);
delete from users where name= 'name5';


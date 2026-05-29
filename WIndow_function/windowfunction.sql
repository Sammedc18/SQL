-- Window functoions practice
-- Assign a unique row number to each employee.
select *, row_number() over(order by employee_id) as row_num from
 campusx.employees;
 
 -- Assign row numbers partitioned by department. 
 select *, row_number() over(partition by department order by employee_id asc) as department
from campusx.employees;

-- Get the highest salary employee per department using ROW_NUMBER.
select * from
(

select employee_id,employee_name,department,salary, row_number() 
over (partition by department  order by salary desc) as highest_salary 
from campusx.employees
)t
where highest_salary <= 2;

-- Get the 2nd highest salary employee per department.
select * from
(

select employee_id,employee_name,department,salary, row_number() 
over (partition by department  order by salary desc) as highest_salary 
from campusx.employees
)t
where highest_salary = 2

-- Show employees ordered by joining_date with row numbers.


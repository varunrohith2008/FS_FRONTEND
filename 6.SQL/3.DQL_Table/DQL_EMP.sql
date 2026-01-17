create  database employeedetails;
use employeedetails;
create table employee(
emp_id int primary key auto_increment,
emp_name varchar(30),
emp_dept varchar(20),
emp_salary varchar(10),
emp_city varchar(20)

);
INSERT INTO employee (emp_name, emp_dept, emp_salary, emp_city) VALUES
("Thor", "Road-Blast", "25000", "Dubai"),
("Hulk", "Building-Broke", "30000", "UK"),
("Iron-Man", "Power-House", "45000", "UAE"),
("Spider-Man", "Makkal-Selvan", "32000", "Tamil-Nadu"),
("Venom", "Attack-Spider", "28000", "Karnataka"),
("Wonder-Woman", "Protector", "26000", "Asia"),
("Nick-Fury", "Agent-Head", "35000", "Ascord");

select emp_dept, count(*) as tot_emp_dept from employee group by emp_dept;
select emp_dept,avg(emp_salary) as avg_salary from employee group by emp_dept;
select emp_city ,count(*) as tot_city from employee group by emp_city;
select emp_dept, min(emp_salary) as min_salary,max(emp_salary) as max_salary from employee group by emp_dept;
select emp_dept, count(*) as totemp from employee group by emp_dept having count(*) > 1;
select emp_dept , count(*) as avg_salary from employee group by emp_dept having avg(emp_salary) > 30000;
select emp_city ,count(*) from employee group by emp_city;
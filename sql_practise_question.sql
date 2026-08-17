use interview;

CREATE TABLE employes (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    department VARCHAR(50),
    salary INT,
    joining_date DATE,
    manager_id INT
);

INSERT INTO employes
(employee_id, employee_name, department_id, department, salary, joining_date, manager_id)
VALUES
(1,  'Rahul',   101, 'IT',       55000, '2022-01-10',  NULL),
(2,  'Amit',    101, 'IT',       70000, '2021-06-15', 1),
(3,  'Sneha',   101, 'IT',       90000, '2020-03-20', 1),
(4,  'Karan',   101, 'IT',       60000, '2023-07-01', 2),
(5,  'Priya',   102, 'HR',       50000, '2022-02-18',  NULL),
(6,  'Neha',    102, 'HR',       65000, '2021-09-12', 5),
(7,  'Megha',   102, 'HR',       72000, '2020-11-10', 5),
(8,  'Vikas',   103, 'Finance',  80000, '2020-04-18',  NULL),
(9,  'Ankit',   103, 'Finance',  60000, '2022-11-05', 8),
(10, 'Simran',  103, 'Finance',  95000, '2019-08-22', 8),
(11, 'Arjun',   103, 'Finance',  70000, '2021-01-30', 8),
(12, 'Rohit',   104, 'Sales',    45000, '2023-05-10',  NULL),
(13, 'Pooja',   104, 'Sales',    75000, '2021-03-14', 12),
(14, 'Nikhil',  104, 'Sales',    65000, '2022-12-10', 12),
(15, 'Tanya',   104, 'Sales',    85000, '2020-06-19', 12),
(16, 'Ravi',    101, 'IT',       70000, '2022-08-15', 2),
(17, 'Anjali',  102, 'HR',       65000, '2023-01-11', 6),
(18, 'Manish',  103, 'Finance',  80000, '2022-05-25', 8),
(19, 'Sakshi',  104, 'Sales',    75000, '2021-07-17', 12),
(20, 'Varun',   101, 'IT',       95000, '2019-12-01', 1);


CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO departments
(department_id, department_name, location)
VALUES
(101, 'IT', 'Delhi'),
(102, 'HR', 'Gurgaon'),
(103, 'Finance', 'Noida'),
(104, 'Sales', 'Delhi');

select * from employes;
select * from departments;

-- Q1. Employee name aur unka department name display karo.

select employee_name, department_name from employes e
join departments d
on e.department_id = d.department_id;

-- Q2. Employee name, salary aur department location display karo.

select employee_name, salary, location from employes e
join departments d
on e.department_id=d.department_id;

-- Q3. Employees jinki salary manager ki salary se greater hai.

select e.employee_name, e.salary,e1.manager_id from employes e
inner join employes e1
on e.employee_id=e1.manager_id
where e.salary>e1.salary;

-- Q4. Har department mein kitne employees hain? Department table se department name bhi display karo.

select d.department_name,count(e.employee_name) as total_employee from employes e
inner join departments d
on e.department_id=d.department_id
group by d.department_name;

-- Q5. IT department ke employees se greater salary wale employees find karo.
select employee_name, salary,department from employes
where salary>(
select max(salary) as max_salary from employes
where department = "IT");

-- Q6. Har department mein kitne employees hain?

select department, count(employee_name) as total_count from employes
group by department;

-- Q7. Har department ki average salary nikalo.

select department, avg(salary) as avg_salary from employes
group by department;

-- Q8. Har department ki maximum salary nikalo.

select department, max(salary) as max_salary from employes
group by department;

-- Q9. Sirf woh departments nikalo jahan 4 se zyada employees hain.

select department, count(employee_name) as total_employes from employes
group by department
having total_employes > 4;

-- Q10. Sirf woh departments nikalo jinki average salary 70,000 se greater hai.

select department, avg(salary) as avg_salary from employes
group by department
having avg_salary >70000;

-- Q11. Employees whose salary is greater than Rahul's salary.

select employee_name, salary from employes
where salary >(
select salary from employes
where employee_name = "Rahul");

-- Q12. Employees whose salary is greater than the company average salary.
select employee_name, salary from employes
where salary >(
select avg(salary) from employes);

-- Q13. Employees whose salary is greater than the average salary of their own department.
select e.employee_name, e.salary, e.department from employes e
join(
select department,avg(salary) as avg_salary from employes
group by department) d
on e.department=d.department
where e.salary>d.avg_salary;

-- Q14. Highest salary wale employee(s) find karo.
select employee_name, salary from employes
where salary=(
select max(salary) as highest_salary from employes);

-- Q15. Second-highest salary wale employee(s) find karo.
with highest_salary as(
select employee_name, salary,
dense_rank() over (order by salary desc) as rnk
from employes)

select salary, employee_name from highest_salary
where rnk =2;

-- Q16. CTE use karke company average se greater salary wale employees find karo.






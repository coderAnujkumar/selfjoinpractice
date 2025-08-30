CREATE TABLE majdoor (
    emp_ID INT PRIMARY KEY,
    emp_name VARCHAR(50),
    job_title VARCHAR(50),
    manager_ID INT,  -- This is a foreign key referring to emp_ID of another employee
    salary BIGINT,
    hire_date DATE
);
INSERT INTO majdoor (emp_ID, emp_name, job_title, manager_ID, salary, hire_date)
VALUES
(1, 'John Doe', 'CEO', NULL, 150000, '2010-01-01'),
(2, 'Alice Smith', 'VP of Marketing', 1, 120000, '2012-03-15'),
(3, 'Bob Johnson', 'VP of Sales', 1, 120000, '2013-06-20'),
(4, 'Carol White', 'Marketing Manager', 2, 90000, '2015-11-01'),
(5, 'David Lee', 'Sales Manager', 3, 90000, '2016-05-10'),
(6, 'Emily Tran', 'Marketing Associate', 4, 60000, '2018-07-12'),
(7, 'Zach King', 'Sales Associate', 5, 65000, '2019-08-25'),
(8, 'Nina Patel', 'Marketing Associate', 4, 60000, '2020-02-18'),
(9, 'Oscar Gomez', 'Sales Associate', 5, 62000, '2021-01-05'),
(10, 'Tracy Morgan', 'Assistant Manager', 2, 80000, '2017-04-20');
select * from majdoor;

select *
from majdoor m1,majdoor m2;
SELECT e1.emp_name AS Employee, e2.emp_name AS Manager
FROM majdoor e1
LEFT JOIN majdoor e2 ON e1.manager_ID = e2.emp_ID;

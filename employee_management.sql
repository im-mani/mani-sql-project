CREATE DATABASE Employee_Management;

USE Employee_Management;

CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50) NOT NULL,
    Department VARCHAR(30),
    Job_Role VARCHAR(40),
    Salary DECIMAL(10,2),
    City VARCHAR(30),
    Joining_Date DATE,
    Experience INT
);

INSERT INTO Employees VALUES
(101,'Aarav Sharma','IT','Developer',55000,'Delhi','2026-10-01',4),
(102,'Priya Verma','HR','HR Manager',45000,'Jaipur','2026-10-02',5),
(103,'Rahul Singh','Finance','Accountant',38000,'Lucknow','2026-10-03',3),
(104,'Neha Gupta','IT','Web Developer',48000,'Noida','2026-10-04',4),
(105,'Rohan Kumar','Marketing','Marketing Executive',35000,'Mumbai','2026-10-05',2),
(106,'Anjali Mishra','IT','Data Analyst',60000,'Bangalore','2026-10-06',5),
(107,'Vikash Yadav','Sales','Sales Executive',32000,'Patna','2026-10-07',3),
(108,'Sneha Patel','HR','HR Executive',30000,'Ahmedabad','2026-10-08',2),
(109,'Aman Verma','Finance','Financial Analyst',52000,'Delhi','2026-10-09',4),
(110,'Pooja Singh','Marketing','SEO Executive',40000,'Jaipur','2026-10-10',3),
(111,'Karan Mehta','IT','Software Engineer',75000,'Pune','2026-10-11',6),
(112,'Simran Kaur','Sales','Sales Manager',65000,'Chandigarh','2026-10-12',5),
(113,'Deepak Sharma','Finance','Accountant',42000,'Lucknow','2026-10-13',2),
(114,'Riya Gupta','IT','UI Developer',50000,'Noida','2026-10-14',3),
(115,'Mohit Kumar','Marketing','Marketing Manager',70000,'Mumbai','2026-10-15',6);

SELECT * FROM Employees;

SELECT Employee_Name, Department, Salary
FROM Employees
WHERE Salary > 45000
ORDER BY Salary DESC;

SELECT Department, COUNT(*) AS Total_Employees
FROM Employees
GROUP BY Department;

SELECT Department, ROUND(AVG(Salary),2) AS Average_Salary
FROM Employees
GROUP BY Department;

SELECT Department, MAX(Salary) AS Highest_Salary
FROM Employees
GROUP BY Department;

SELECT Department, MIN(Salary) AS Lowest_Salary
FROM Employees
GROUP BY Department;

SELECT Department, COUNT(*) AS Total_Employees
FROM Employees
GROUP BY Department
HAVING COUNT(*) >= 3;

SELECT Employee_Name, Salary
FROM Employees
WHERE Salary BETWEEN 40000 AND 60000;

SELECT City, COUNT(*) AS Total_Employees
FROM Employees
GROUP BY City
ORDER BY Total_Employees DESC;

SELECT *
FROM Employees
WHERE Employee_Name LIKE 'A%';

SELECT *
FROM Employees
WHERE City IN ('Delhi','Jaipur','Noida');

SELECT Employee_Name, Salary
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);

SELECT MAX(Salary) AS Second_Highest_Salary
FROM Employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM Employees
);

SELECT Employee_Name, Salary,
CASE
    WHEN Salary >= 60000 THEN 'High Salary'
    WHEN Salary >= 40000 THEN 'Medium Salary'
    ELSE 'Low Salary'
END AS Salary_Category
FROM Employees;

SELECT Employee_Name, Department, Salary,
DENSE_RANK() OVER (
    PARTITION BY Department
    ORDER BY Salary DESC
) AS Department_Rank
FROM Employees;

SELECT Employee_Name, Salary,
ROW_NUMBER() OVER (
    ORDER BY Salary DESC
) AS Employee_Rank
FROM Employees;

SELECT
COUNT(*) AS Total_Employees,
SUM(Salary) AS Total_Salary,
ROUND(AVG(Salary),2) AS Average_Salary,
MAX(Salary) AS Highest_Salary,
MIN(Salary) AS Lowest_Salary
FROM Employees;

SELECT *
FROM Employees
WHERE MONTH(Joining_Date) = 10
AND YEAR(Joining_Date) = 2026;

UPDATE Employees
SET Salary = Salary + 5000
WHERE Department = 'IT';

SELECT * FROM Employees
WHERE Department = 'IT';

SELECT Department, SUM(Salary) AS Department_Salary
FROM Employees
GROUP BY Department
ORDER BY Department_Salary DESC;
USE employee_management;
show tables;
select * from employees;
select employee_name, salary
from employees
where salary > 50000
order by salary desc;
select * from employees;
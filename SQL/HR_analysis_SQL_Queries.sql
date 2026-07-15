create database hr_analytics;
USE hr_analytics;

-- Query 1 : Total Employees
SELECT COUNT(*) AS total_employees FROM hr_data;


-- 	Query 2 : Attrition Rate
SELECT ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS attrition_rate
FROM hr_data;


-- Query 3 : Employees by Department
SELECT Department,
COUNT(*) AS total_employees
FROM hr_data
GROUP BY Department
ORDER BY total_employees DESC;


-- Query 4: Attrition by Department
SELECT Department,
COUNT(*) AS employees_left
FROM hr_data
WHERE Attrition='Yes'
GROUP BY Department
ORDER BY employees_left DESC;


-- Query 5: Attrition by Job Role
SELECT JobRole,
COUNT(*) AS employees_left
FROM hr_data
WHERE Attrition='Yes'
GROUP BY JobRole
ORDER BY employees_left DESC;


-- Query 6: Average Monthly Income by Department
SELECT Department,
ROUND(AVG(MonthlyIncome),2) AS avg_salary
FROM hr_data
GROUP BY Department
ORDER BY avg_salary DESC;


-- Query 7 : Employees Working Overtime
SELECT OverTime, COUNT(*) AS total
FROM hr_data
GROUP BY OverTime;


-- Query 8 : Attrition by Overtime
SELECT OverTime, COUNT(*) AS employees_left
FROM hr_data
WHERE Attrition='Yes'
GROUP BY OverTime;


-- Query 9 :Average Age by Department
SELECT Department,
ROUND(AVG(Age),1) AS average_age
FROM hr_data
GROUP BY Department;


-- Query 10:Job Satisfaction Distribution
SELECT JobSatisfaction,COUNT(*) AS employees
FROM hr_data
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;


-- Query 11: Work-Life Balance Distribution
SELECT WorkLifeBalance, COUNT(*) AS employees
FROM hr_data
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;


-- Query 12: Average Years at Company
SELECT ROUND(AVG(YearsAtCompany),2) AS average_years
FROM hr_data;


-- Query 13: Average Salary by Job Role
SELECT JobRole, ROUND(AVG(MonthlyIncome),2) AS average_salary
FROM hr_data
GROUP BY JobRole
ORDER BY average_salary DESC;


-- Query 14: CTE – Department Average Salary
WITH DeptSalary AS (
    SELECT Department,
           AVG(MonthlyIncome) AS avg_salary
    FROM hr_data
    GROUP BY Department
)
SELECT *
FROM DeptSalary
ORDER BY avg_salary DESC;


-- Query 15:Subquery – Employees Above Average Salary
SELECT EmployeeNumber,
       JobRole,
       MonthlyIncome
FROM hr_data
WHERE MonthlyIncome >
      (SELECT AVG(MonthlyIncome) FROM hr_data);


-- Query 16 : Window Function – Highest Salary in Each Department
SELECT Department,
       JobRole,
       MonthlyIncome,
       DENSE_RANK() OVER (
           PARTITION BY Department
           ORDER BY MonthlyIncome DESC
       ) AS dept_rank
FROM hr_data;





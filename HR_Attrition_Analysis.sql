USE hr_analytics;

SELECT *
FROM hr_employee
LIMIT 10;
SELECT COUNT(*) AS total_employees
FROM hr_employee;
SELECT COUNT(*) AS Total_Employees
FROM hr_employee;
SELECT COUNT(*) AS Employees_Left
FROM hr_employee
WHERE Attrition = 'Yes';
SELECT
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM hr_employee;
SELECT
    Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM hr_employee
GROUP BY Department;
SELECT
    Gender,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left
FROM hr_employee
GROUP BY Gender;
SELECT
    OverTime,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM hr_employee
GROUP BY OverTime;
SELECT
    JobRole,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left
FROM hr_employee
GROUP BY JobRole
ORDER BY Employees_Left DESC;
SELECT
    JobSatisfaction,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left
FROM hr_employee
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;
SELECT
    ROUND(AVG(Age), 2) AS Average_Age
FROM hr_employee;
SELECT
    EmployeeNumber,
    Age,
    Department,
    JobRole,
    YearsAtCompany
FROM hr_employee
WHERE YearsAtCompany > 10
ORDER BY YearsAtCompany DESC;
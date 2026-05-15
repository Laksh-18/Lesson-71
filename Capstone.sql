-- Create the DEPARTMENT1 table if it does not exist

    CREATE TABLE IF NOT EXISTS DEPARTMENT1 (

EMPLOYEE_ID TEXT,

NAME TEXT,

DEPARTMENT_ID TEXT,

MANAGER_ID TEXT,

SALARY REAL

);

-- Insert sample data into the DEPARTMENT table

INSERT INTO DEPARTMENT1 (EMPLOYEE_ID, NAME, DEPARTMENT_ID, MANAGER_ID, SALARY) VALUES

('100', 'STEVEN KING', '90', '100', 24000),

('101', 'JAMES BOND', '90', '100', 25000),

('102', 'JOHN DOE', '90', '100', 26000),

('103', 'JANE SMITH', '90', '100', 27000),

('104', 'ALICE JOHNSON', '90', '100', 28000),

('105', 'BOB BROWN', '90', '100', 29000),

('106', 'CHARLIE DAVIS', '90', '100', 30000),

('107', 'DAVID WILSON', '90', '100', 31000);

-- Query to count the number of employees in each department

SELECT

DEPARTMENT_ID AS "Department Code",

COUNT(*) AS "Number of Employees"

FROM DEPARTMENT1

GROUP BY DEPARTMENT_ID;

-- Query to sum the salary of each department

SELECT

DEPARTMENT_ID AS "Department Code",

SUM(SALARY) AS "Total Salary"

FROM DEPARTMENT1

GROUP BY DEPARTMENT_ID;

-- Query to count the number of employees and sum the salary of each department

SELECT

DEPARTMENT_ID AS "Department Code",

COUNT(*) AS "Number of Employees",

SUM(SALARY) AS "Total Salary"

FROM DEPARTMENT1

GROUP BY DEPARTMENT_ID;

-- Query to sum the salary of employees with a specific manager

SELECT

DEPARTMENT_ID AS "Department Code",

SUM(SALARY) AS "Total Salary"

FROM DEPARTMENT1

WHERE MANAGER_ID = '100'

GROUP BY DEPARTMENT_ID;

-- Query to find departments with more than 2 employees

SELECT

DEPARTMENT_ID AS "Department Code",

COUNT(*) AS "Number of Employees"

FROM DEPARTMENT1

GROUP BY DEPARTMENT_ID

HAVING COUNT(*) > 2;
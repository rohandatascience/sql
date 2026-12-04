
SELECT * FROM employee

--subquery -- A Subquery is a query inside another query.

--Which employees earn more than the company's average salary?

SELECT *
FROM Employee
WHERE salary > (
    SELECT AVG(salary)  --9750
    FROM Employee
);

---Who is the highest-paid employee in the company?

select * from employee

SELECT *
FROM Employee
WHERE salary = (
    SELECT MAX(salary)
    FROM Employee
);

-------------------------

---CTE stands for Common Table Expression.

------It allows us to create a temporary named result set using WITH, which we can use in the main query.

-- Which employees earn more than the company's average salary?
SELECT * FROM employee
---

WITH AvgSalary AS
(
    SELECT AVG(salary) AS avg_salary
    FROM Employee
)
SELECT *
FROM Employee
WHERE salary > (
    SELECT avg_salary
    FROM AvgSalary
);

--Subquery: Query inside a query.
--CTE: Give a name to a query result and use it in another query.

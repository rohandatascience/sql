/* 
RANK()	        Assigns the same rank to ties and skips the next rank
DENSE_RANK()	Assigns the same rank to ties without skipping ranks
ROW_NUMBER()	Assigns a unique sequential number to every row 
*/


SELECT * FROM employee ORDER BY salary DESC

SELECT  emp_id, 
		emp_name, 
		dept_id, 
		salary,
		RANK() OVER (Partition by dept_id Order BY salary DESC) as rk,
		DENSE_RANK() OVER (Partition by dept_id Order BY salary DESC) as dense_rk,
		ROW_NUMBER() OVER (Partition by dept_id Order BY salary DESC) as row_no_rk
FROM employee


/*
Rank employees based on salary within each department (highest salary gets rank 1)*/
--
-- where salary_rank =1

WITH cte as ( 
	SELECT
		emp_name,
		dept_id,
		salary,
		RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS salary_rank
	FROM employee
)
SELECT * FROM cte where salary_rank=1

---Employees with the same salary get the same rank. The next rank is skipped.


----Find the salary ranking of employees within each department without skipping ranks
---What is the salary rank of each employee, 
---considering that employees with the same salary should have the same rank and there should be no gaps in ranking

SELECT * FROM employee ORDER BY dept_id

With cte as (
SELECT
    emp_name,
    dept_id,
    salary,
    DENSE_RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS salary_dense_rank
FROM employee

)
SELECT * FROM cte where salary_dense_rank=2


---Assign a unique serial number to each employee within their department based on salary.
--Can we assign a unique sequence number to every employee, starting from the highest-paid employee in each department?"
-- Every employee gets a unique number, even when multiple employees have the same salary.


SELECT
    emp_name,
    dept_id,
    salary,
    ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS row_num
FROM employee;


---Function	Simple meaning
--RANK()	Same salary = same rank; skips next rank
--DENSE_RANK()	Same salary = same rank; doesn't skip
--ROW_NUMBER()	Every employee gets a unique number
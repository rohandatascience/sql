/* lead lag LEAD(sales,1) OVER (Order BY order_year) as next_year_sales

LAG():
- Compare this month's sales with last month's sales.
- Compare current year's revenue with previous year's revenue.

LEAD():
- Compare this month's sales with next month's sales.
- Identify the next purchase date of a customer.

*/ 

SELECT * FROM orders
-------------------------

WITH yearly_sales AS
(
    SELECT
        YEAR(order_date) AS order_year,
        ROUND(SUM(sales), 2) AS sales
    FROM orders
    GROUP BY YEAR(order_date) 
	--Order by YEAR(order_date)
),
prev_year_sales AS
(
    SELECT
        *,
        LAG(sales, 1) OVER (ORDER BY order_year) AS prev_year_sales
    FROM yearly_sales
)
SELECT
    order_year,
    sales,
    prev_year_sales,
    ROUND(
        ((sales - prev_year_sales) / prev_year_sales) * 100,
        2
    ) AS sales_growth_percentage
FROM prev_year_sales;

----Look at the 2019 growth of -2.83%.
---- With LAG(), SQL calculates it in the 2019 row by comparing 2019 sales against 2018 sales.
---------------------------------
WITH yearly_sales AS
(
    SELECT
        YEAR(order_date) AS order_year,
        ROUND(SUM(sales), 2) AS sales
    FROM orders
    GROUP BY YEAR(order_date) --order by YEAR(order_date)
)

SELECT
    order_year,
    sales,
    LEAD(sales, 1) OVER (ORDER BY order_year) AS next_year_sales,

    ROUND(
        ((LEAD(sales, 1) OVER (ORDER BY order_year) - sales) / sales) * 100,
        2
    ) AS next_year_growth_percentage

FROM yearly_sales;
-----With LEAD(), SQL calculates it in the 2018 row by comparing 2019 sales against 2018 sales.

/*
2. What is actually happening?
Look at the 2019 growth of -2.83%.
- With LAG(), SQL calculates it in the 2019 row by comparing 2019 sales against 2018 sales.
- With LEAD(), SQL calculates it in the 2018 row by comparing 2019 sales against 2018 sales.
The calculation is identical, but the result is assigned to a different year.

3. When should you use each function?

Compare current sales with previous year's sales	LAG
Compare current sales with next year's sales	LEAD 
*/
--------------------------------
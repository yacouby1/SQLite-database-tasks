-- Tool used: VS Code with SQLTools (SQLite)
-- Verified queries by running them and checking returned tables

-- TASK 1: Top 5 Customers by Total Spend

SELECT 
c.first_name || ' ' || c.last_name AS customer_name,
SUM(oi.quantity * oi.unit_price) AS total_spend
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
GROUP BY c.id, c.first_name, c.last_name
ORDER BY total_spend DESC
LIMIT 5;


-- TASK 2: Total Revenue by Product Category

SELECT 
p.category,
SUM(oi.quantity * oi.unit_price) AS revenue

FROM order_items oi
JOIN products p ON oi.product_id = p.id
JOIN orders o ON oi.order_id = o.id

GROUP BY p.category
ORDER BY revenue DESC;

-- TASK 3: Employees Earning Above Their Department Average

SELECT 
e.first_name,
e.last_name,
d.name AS department_name,
e.salary,

(
SELECT AVG(e2.salary)
FROM employees e2
WHERE e2.department_id = e.department_id
) AS dept_avg

FROM employees e
JOIN departments d ON e.department_id = d.id

WHERE e.salary > (
SELECT AVG(e2.salary)
FROM employees e2
WHERE e2.department_id = e.department_id
)

ORDER BY d.name, e.salary DESC;

-- TASK 4: Cities with the Most Loyal Customers

SELECT 
city,
COUNT(*) AS gold_customers
FROM customers
WHERE loyalty_level = 'Gold'
GROUP BY city
ORDER BY gold_customers DESC, city;
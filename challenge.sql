-- Task 1
SELECT c.first_name || ' ' || c.last_name AS customer_full_name, sum(oi.quantity * oi.unit_price) AS total_spend
FROM customers c
JOIN orders o ON o.customer_id = c.id
JOIN order_items oi ON oi.order_id = o.id
GROUP BY c.id
ORDER BY total_spend DESC
LIMIT 5;

-- Task 2
SELECT p.category, sum(oi.quantity * oi.unit_price) AS revenue
FROM products p
JOIN order_items oi ON oi.product_id = p.id
GROUP BY p.category
ORDER BY Revenue DESC;

-- Task 3
SELECT e.first_name, e.last_name, d.name AS department_name, e.salary AS employee_salary, ROUND(a.avg_sal, 2) AS department_average
FROM employees e
JOIN departments d ON e.department_id = d.id
JOIN (
    SELECT department_id, AVG(salary) avg_sal
    FROM employees
    GROUP BY department_id
) a ON e.department_id = a.department_id
WHERE e.salary > a.avg_sal
ORDER BY d.name, e.salary DESC;

-- Task 4
SELECT c.city, COUNT(*) AS gold_customer_count
FROM customers c
WHERE c.loyalty_level = "Gold"
GROUP BY c.city
ORDER BY gold_customer_count DESC;



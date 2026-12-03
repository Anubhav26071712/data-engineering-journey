WITH dept_stats AS (
    SELECT department, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department
)
SELECT e.name, e.salary
FROM employees e
INNER JOIN dept_stats d ON e.department = d.department
WHERE e.salary > d.avg_salary;


-- ===== Part A =====
-- 1
SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- 2
SELECT name, salary
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- 3
SELECT MAX(salary) AS second_highest
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);            -- 88000

SELECT name, salary
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
    WHERE salary < (SELECT MAX(salary) FROM employees)
);                                                             -- Divya Reddy

-- 4
SELECT name, department
FROM employees
WHERE department IN (SELECT dept_name FROM departments WHERE budget > 2500000);

-- 5
SELECT name FROM customers
WHERE customer_id IN (SELECT customer_id FROM orders);         -- 13 rows

SELECT name FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM orders);     -- 2 rows

-- 6
SELECT 'row aayi' AS result WHERE 5 NOT IN (1, 2, 3);          -- 1 row
SELECT 'row aayi' AS result WHERE 5 NOT IN (1, 2, NULL);       -- 0 rows

-- 7
SELECT order_id, amount
FROM orders
WHERE amount > (SELECT AVG(amount) FROM orders);

-- 8
SELECT name,
       salary,
       (SELECT ROUND(AVG(salary), 2) FROM employees) AS company_avg,
       ROUND(salary - (SELECT AVG(salary) FROM employees), 2) AS diff
FROM employees;

-- ===== Part B =====
-- 9
SELECT c.name
FROM customers c
WHERE EXISTS (
    SELECT 1 FROM orders o
    WHERE o.customer_id = c.customer_id AND o.amount > 2000
);

-- 10
SELECT c.name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id
);

SELECT p.product_name
FROM products p
WHERE NOT EXISTS (
    SELECT 1 FROM order_items oi WHERE oi.product_id = p.product_id
);

-- 11
SELECT e.name, e.department, e.salary
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department = e.department
);

-- 12
SELECT e.name, e.department, e.salary
FROM employees e
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.department = e.department
);

-- 13
SELECT e.name
FROM employees e
WHERE NOT EXISTS (
    SELECT 1 FROM performance_reviews r WHERE r.emp_id = e.emp_id
);

-- ===== Part C =====
-- 14
SELECT ROUND(AVG(total), 2) AS avg_customer_total
FROM (
    SELECT customer_id, SUM(amount) AS total
    FROM orders
    GROUP BY customer_id
) t;                                                           -- 2072.31

SELECT c.name, SUM(o.amount) AS total_spent
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING SUM(o.amount) > (
    SELECT AVG(total)
    FROM (
        SELECT SUM(amount) AS total
        FROM orders
        GROUP BY customer_id
    ) t
)
ORDER BY total_spent DESC;

-- 15
SELECT e.name, e.department, e.salary,
       ROUND(d.avg_salary, 2)            AS dept_avg,
       ROUND(e.salary - d.avg_salary, 2) AS diff
FROM employees e
INNER JOIN (
    SELECT department, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department
) d ON e.department = d.department;

-- ===== Part D =====
-- 16
WITH avg_sal AS (
    SELECT AVG(salary) AS avg_salary FROM employees
)
SELECT e.name, e.salary
FROM employees e
CROSS JOIN avg_sal a
WHERE e.salary > a.avg_salary;

-- 17
WITH dept_stats AS (
    SELECT department, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department
)
SELECT e.name, e.department, e.salary
FROM employees e
INNER JOIN dept_stats d ON e.department = d.department
WHERE e.salary > d.avg_salary;

-- 18
WITH customer_totals AS (
    SELECT customer_id, SUM(amount) AS total_spent, COUNT(*) AS order_count
    FROM orders
    GROUP BY customer_id
)
SELECT c.country,
       COUNT(*)                        AS customers_with_orders,
       SUM(ct.total_spent)             AS revenue,
       ROUND(AVG(ct.total_spent), 2)   AS avg_per_customer
FROM customers c
INNER JOIN customer_totals ct ON c.customer_id = ct.customer_id
GROUP BY c.country
ORDER BY revenue DESC;

-- 19
WITH monthly AS (
    SELECT EXTRACT(MONTH FROM order_date) AS order_month, SUM(amount) AS revenue
    FROM orders
    GROUP BY EXTRACT(MONTH FROM order_date)
)
SELECT order_month, revenue
FROM monthly
WHERE revenue > (SELECT AVG(revenue) FROM monthly)
ORDER BY order_month;

-- 20
WITH ct AS (
    SELECT c.customer_id, c.name, c.country, SUM(o.amount) AS total
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.name, c.country
)
SELECT name, country, total
FROM ct
WHERE total = (
    SELECT MAX(ct2.total)
    FROM ct ct2
    WHERE ct2.country = ct.country
)
ORDER BY total DESC;

-- ===== Part E =====
-- 21
SELECT SUM(o.amount) AS wrong_total                            -- 11730 (fan-out)
FROM customers c
INNER JOIN orders o       ON c.customer_id = o.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
WHERE c.name = 'Aarav Kapoor';

SELECT SUM(o.amount) AS right_total                            -- 5510
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
WHERE c.name = 'Aarav Kapoor';

-- 22
WITH order_totals AS (
    SELECT customer_id, SUM(amount) AS total_amount
    FROM orders
    GROUP BY customer_id
),
item_totals AS (
    SELECT o.customer_id, SUM(oi.quantity) AS total_units
    FROM orders o
    INNER JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.customer_id
)
SELECT c.name, ot.total_amount, it.total_units
FROM customers c
INNER JOIN order_totals ot ON c.customer_id = ot.customer_id
INNER JOIN item_totals it  ON c.customer_id = it.customer_id
ORDER BY ot.total_amount DESC;

-- ===== Bonus =====
-- 23
WITH RECURSIVE nums AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM nums WHERE n < 5
)
SELECT n FROM nums;

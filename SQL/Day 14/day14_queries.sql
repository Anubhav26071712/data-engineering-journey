-- ===== Part A: Aggregate ko window banana =====
-- 1
SELECT name, salary,
       SUM(salary) OVER () AS company_total,
       ROUND(salary * 100.0 / SUM(salary) OVER (), 2) AS pct
FROM employees
ORDER BY salary DESC;

-- 2
SELECT name, department, salary,
       ROUND(AVG(salary) OVER (PARTITION BY department), 2) AS dept_avg,
       ROUND(salary - AVG(salary) OVER (PARTITION BY department), 2) AS diff
FROM employees;

-- 3
SELECT name, department, salary,
       ROUND(salary * 100.0 / SUM(salary) OVER (PARTITION BY department), 2) AS pct_of_dept
FROM employees;

-- 4
SELECT department, ROUND(AVG(salary), 2) AS dept_avg
FROM employees
GROUP BY department;                                                 -- 5 rows

SELECT name, department, ROUND(AVG(salary) OVER (PARTITION BY department), 2) AS dept_avg
FROM employees;                                                      -- 20 rows

-- 5
WITH x AS (
    SELECT name, department, salary,
           AVG(salary) OVER (PARTITION BY department) AS dept_avg
    FROM employees
)
SELECT name, department, salary
FROM x
WHERE salary > dept_avg;                                             -- 8 rows

-- 6
SELECT name, department,
       COUNT(*) OVER (PARTITION BY department) AS dept_size
FROM employees;

-- ===== Part B: Ranking =====
-- 7
SELECT name, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC) AS rn
FROM employees
ORDER BY rn;

-- 8
SELECT name, score,
       ROW_NUMBER() OVER (ORDER BY score DESC, name) AS rn,
       RANK()       OVER (ORDER BY score DESC)       AS rnk,
       DENSE_RANK() OVER (ORDER BY score DESC)       AS dense_rnk
FROM (VALUES ('Asha', 90), ('Bhanu', 85), ('Chirag', 85),
             ('Divya', 70), ('Esha', 70), ('Farhan', 60)) AS t(name, score)
ORDER BY score DESC, name;

-- 9
WITH r AS (
    SELECT name, score,
           DENSE_RANK() OVER (ORDER BY score DESC) AS dr
    FROM (VALUES ('Asha', 90), ('Bhanu', 85), ('Chirag', 85),
                 ('Divya', 70), ('Esha', 70), ('Farhan', 60)) AS t(name, score)
)
SELECT name, score FROM r WHERE dr = 2;

-- 10
SELECT name, department, salary,
       RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS dept_rank
FROM employees
ORDER BY department, dept_rank;

-- 11
WITH ranked AS (
    SELECT name, department, salary,
           ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) AS rn
    FROM employees
)
SELECT name, department, salary, rn
FROM ranked
WHERE rn <= 2
ORDER BY department, rn;

-- 12
WITH ranked AS (
    SELECT name, department, salary,
           ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) AS rn
    FROM employees
)
SELECT name, department, salary
FROM ranked
WHERE rn = 1;

-- 13
WITH ranked AS (
    SELECT name, department, salary,
           DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS dr
    FROM employees
)
SELECT name, department, salary
FROM ranked
WHERE dr = 2;

-- 14
WITH ranked AS (
    SELECT name, salary,
           DENSE_RANK() OVER (ORDER BY salary DESC) AS dr
    FROM employees
)
SELECT name, salary FROM ranked WHERE dr = 3;                        -- Priya Singh, 82000

WITH ranked AS (
    SELECT name, salary,
           DENSE_RANK() OVER (ORDER BY salary DESC) AS dr
    FROM employees
)
SELECT name, salary FROM ranked WHERE dr = 2;                        -- Divya Reddy, 88000

-- 15
SELECT name, salary,
       NTILE(4) OVER (ORDER BY salary DESC) AS bucket
FROM employees
ORDER BY salary DESC;

-- 16
WITH ranked AS (
    SELECT review_id, emp_id, rating, review_year,
           ROW_NUMBER() OVER (PARTITION BY emp_id ORDER BY review_year DESC) AS rn
    FROM performance_reviews
)
SELECT emp_id, rating, review_year
FROM ranked
WHERE rn = 1
ORDER BY emp_id;                                                     -- 15 rows

-- 17
WITH numbered AS (
    SELECT order_id, customer_id, amount, order_date,
           ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date, order_id)           AS rn_first,
           ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date DESC, order_id DESC) AS rn_last
    FROM orders
)
SELECT customer_id, order_id, amount FROM numbered WHERE rn_first = 1 ORDER BY customer_id;       -- 13 rows
SELECT SUM(amount) FROM numbered WHERE rn_first = 1;                                              -- 11610
SELECT customer_id, order_id, amount FROM numbered WHERE rn_last = 1 AND customer_id = 1;         -- 1800
SELECT SUM(amount) FROM numbered WHERE rn_last = 1;                                               -- 13890

-- ===== Part C: LAG, LEAD, running total =====
-- 18
SELECT name, hire_date, salary,
       LAG(salary)             OVER (ORDER BY hire_date) AS prev_salary,
       salary - LAG(salary)    OVER (ORDER BY hire_date) AS diff,
       LEAD(salary)            OVER (ORDER BY hire_date) AS next_salary,
       LAG(salary, 1, 0)       OVER (ORDER BY hire_date) AS prev_or_zero
FROM employees
ORDER BY hire_date;

-- 19
SELECT name, hire_date, salary,
       SUM(salary) OVER (ORDER BY hire_date
                         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total
FROM employees
ORDER BY hire_date;

-- 20
SELECT name, hire_date, salary,
       ROUND(AVG(salary) OVER (ORDER BY hire_date
                               ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS moving_avg_3
FROM employees
ORDER BY hire_date;

-- 21
SELECT customer_id, order_id, order_date,
       order_date - LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) AS days_since_prev
FROM orders
ORDER BY customer_id, order_date;

WITH gaps AS (
    SELECT customer_id, order_id,
           order_date - LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) AS gap
    FROM orders
)
SELECT c.name, g.gap
FROM gaps g
INNER JOIN customers c ON g.customer_id = c.customer_id
WHERE g.gap IS NOT NULL
ORDER BY g.gap DESC
LIMIT 1;                                                             -- Sanjay Gupta, 169

-- 22
WITH monthly AS (
    SELECT DATE_TRUNC('month', order_date)::date AS month, SUM(amount) AS revenue
    FROM orders
    GROUP BY 1
)
SELECT month, revenue,
       revenue - LAG(revenue) OVER (ORDER BY month) AS change,
       ROUND((revenue - LAG(revenue) OVER (ORDER BY month)) * 100.0
             / LAG(revenue) OVER (ORDER BY month), 2) AS pct_change,
       SUM(revenue) OVER (ORDER BY month ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_revenue
FROM monthly
ORDER BY month;

-- 23
SELECT customer_id, order_id, order_date, amount,
       SUM(amount) OVER (PARTITION BY customer_id
                         ORDER BY order_date, order_id
                         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total
FROM orders
WHERE customer_id = 1
ORDER BY order_date;

-- 24
SELECT name, department, salary,
       FIRST_VALUE(name) OVER (PARTITION BY department ORDER BY salary DESC) AS top_earner
FROM employees
ORDER BY department, salary DESC;

-- 25
SELECT name, department, salary,
       LAST_VALUE(name) OVER (PARTITION BY department ORDER BY salary DESC) AS last_default,   -- galat (apni hi row)
       LAST_VALUE(name) OVER (PARTITION BY department ORDER BY salary DESC
                              ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS last_correct
FROM employees
ORDER BY department, salary DESC;

-- 26
SELECT review_id, rating,
       SUM(rating) OVER (ORDER BY rating) AS running_default                                   -- tie wali rows ek saath kudti hain
FROM performance_reviews
ORDER BY rating, review_id;

SELECT review_id, rating,
       SUM(rating) OVER (ORDER BY rating, review_id ROWS UNBOUNDED PRECEDING) AS running_rows
FROM performance_reviews
ORDER BY rating, review_id;

-- ===== Part D: Duplicates hatana =====
-- 27
WITH cleaned AS (
    SELECT id,
           INITCAP(REGEXP_REPLACE(TRIM(name), '\s+', ' ', 'g')) AS clean_name,
           NULLIF(LOWER(TRIM(email)), '') AS clean_email
    FROM customers_raw
),
numbered AS (
    SELECT id, clean_name, clean_email,
           ROW_NUMBER() OVER (PARTITION BY clean_name, clean_email ORDER BY id) AS rn
    FROM cleaned
)
SELECT id, clean_name, clean_email
FROM numbered
WHERE rn = 1
ORDER BY id;                                                         -- 9 rows, id 6 nahi

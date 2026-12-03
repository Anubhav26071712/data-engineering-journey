-- ===== Part A: Set operations =====
-- 1
SELECT city FROM employees UNION SELECT location FROM departments;         -- 12 rows
SELECT city FROM employees UNION ALL SELECT location FROM departments;     -- 26 rows

-- 2
SELECT city FROM employees
INTERSECT
SELECT location FROM departments
ORDER BY 1;                                                                -- 4 rows

-- 3
SELECT city FROM employees
EXCEPT
SELECT location FROM departments;                                          -- 8 rows (NULL bhi)

SELECT city FROM employees WHERE city IS NOT NULL
EXCEPT
SELECT location FROM departments
ORDER BY 1;                                                                -- 7 rows

SELECT location FROM departments
EXCEPT
SELECT city FROM employees;                                                -- 0 rows

-- 4
SELECT name, 'employee' AS person_type FROM employees
UNION ALL
SELECT name, 'customer' FROM customers;                                    -- 35 rows

SELECT person_type, COUNT(*) AS total
FROM (
    SELECT name, 'employee' AS person_type FROM employees
    UNION ALL
    SELECT name, 'customer' FROM customers
) t
GROUP BY person_type;

-- 5
SELECT name FROM employees UNION SELECT name, country FROM customers;      -- ERROR: columns ki ginti alag
SELECT salary FROM employees UNION SELECT name FROM customers;             -- ERROR: types mel nahi khate
SELECT CAST(salary AS VARCHAR) FROM employees
UNION
SELECT name FROM customers;                                                -- 35 rows

-- 6
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department
UNION ALL
SELECT 'TOTAL', SUM(salary)
FROM employees
ORDER BY 2 DESC;

-- 7
SELECT customer_id FROM orders
WHERE order_date >= DATE '2026-01-01' AND order_date < DATE '2026-04-01'
INTERSECT
SELECT customer_id FROM orders
WHERE order_date >= DATE '2026-07-01' AND order_date < DATE '2026-10-01'
ORDER BY 1;                                                                -- 3, 4, 5, 6, 7

SELECT name FROM customers
WHERE customer_id IN (
    SELECT customer_id FROM orders
    WHERE order_date >= DATE '2026-01-01' AND order_date < DATE '2026-04-01'
    INTERSECT
    SELECT customer_id FROM orders
    WHERE order_date >= DATE '2026-07-01' AND order_date < DATE '2026-10-01'
);

-- 8
SELECT customer_id FROM orders
WHERE order_date >= DATE '2026-01-01' AND order_date < DATE '2026-04-01'
EXCEPT
SELECT customer_id FROM orders
WHERE order_date >= DATE '2026-07-01' AND order_date < DATE '2026-10-01'
ORDER BY 1;                                                                -- 1, 2

SELECT customer_id FROM orders
WHERE order_date >= DATE '2026-07-01' AND order_date < DATE '2026-10-01'
EXCEPT
SELECT customer_id FROM orders
WHERE order_date >= DATE '2026-01-01' AND order_date < DATE '2026-04-01'
ORDER BY 1;                                                                -- 9, 12, 13

-- 9
SELECT customer_id FROM orders
WHERE order_date >= DATE '2026-01-01' AND order_date < DATE '2026-04-01'
INTERSECT
SELECT customer_id FROM orders
WHERE order_date >= DATE '2026-04-01' AND order_date < DATE '2026-07-01'
INTERSECT
SELECT customer_id FROM orders
WHERE order_date >= DATE '2026-07-01' AND order_date < DATE '2026-10-01';  -- 3 (Rohan Das)

-- 10
SELECT emp_id FROM employees
EXCEPT
SELECT emp_id FROM performance_reviews
ORDER BY 1;                                                                -- 11, 14, 16, 17, 18, 19, 20

SELECT emp_id FROM performance_reviews
EXCEPT
SELECT emp_id FROM employees
ORDER BY 1;                                                                -- 98, 99

-- 11
SELECT 'Large' AS order_size, COUNT(*) AS order_count FROM orders WHERE amount >= 2000
UNION ALL
SELECT 'Medium', COUNT(*) FROM orders WHERE amount >= 1000 AND amount < 2000
UNION ALL
SELECT 'Small', COUNT(*) FROM orders WHERE amount < 1000;                  -- 4, 6, 15


-- ===== Part B: String functions =====
-- 12
SELECT COUNT(*) FROM customers_raw;                                        -- 10

-- 13
SELECT id, name, LENGTH(name) AS raw_len, LENGTH(TRIM(name)) AS trimmed_len
FROM customers_raw
WHERE id IN (1, 5);

-- 14
SELECT id, INITCAP(REGEXP_REPLACE(TRIM(name), '\s+', ' ', 'g')) AS clean_name
FROM customers_raw
ORDER BY id;

-- 15
SELECT id, NULLIF(LOWER(TRIM(email)), '') AS clean_email
FROM customers_raw
ORDER BY id;

SELECT COUNT(*) - COUNT(NULLIF(LOWER(TRIM(email)), '')) AS null_emails
FROM customers_raw;                                                        -- 1

SELECT COUNT(*) AS valid_emails
FROM customers_raw
WHERE LOWER(TRIM(email)) LIKE '%_@_%._%';                                  -- 7

-- 16
SELECT CASE LOWER(TRIM(country))
           WHEN 'india' THEN 'India'
           WHEN 'usa'   THEN 'USA'
           WHEN 'uk'    THEN 'UK'
       END AS clean_country,
       COUNT(*) AS customers
FROM customers_raw
GROUP BY CASE LOWER(TRIM(country))
             WHEN 'india' THEN 'India'
             WHEN 'usa'   THEN 'USA'
             WHEN 'uk'    THEN 'UK'
         END;

-- 17
SELECT id,
       CAST(NULLIF(TRIM(REPLACE(REPLACE(REPLACE(amount_text, '₹', ''), 'Rs.', ''), ',', '')), '') AS INT) AS amount
FROM customers_raw
ORDER BY id;

SELECT SUM(CAST(NULLIF(TRIM(REPLACE(REPLACE(REPLACE(amount_text, '₹', ''), 'Rs.', ''), ',', '')), '') AS INT)) AS total_amount
FROM customers_raw;                                                        -- 9630

-- 18
SELECT NULLIF(SPLIT_PART(LOWER(TRIM(email)), '@', 2), '') AS domain,
       COUNT(*) AS customers
FROM customers_raw
GROUP BY NULLIF(SPLIT_PART(LOWER(TRIM(email)), '@', 2), '')
ORDER BY customers DESC;

-- 19
SELECT name,
       SPLIT_PART(name, ' ', 1) AS first_name,
       SPLIT_PART(name, ' ', 2) AS last_name,
       LEFT(SPLIT_PART(name, ' ', 1), 1) || LEFT(SPLIT_PART(name, ' ', 2), 1) AS initials,
       LOWER(SPLIT_PART(name, ' ', 1)) || '.' || LOWER(SPLIT_PART(name, ' ', 2)) || '@datacorp.com' AS work_email
FROM employees
WHERE emp_id IN (1, 12);

-- 20
SELECT COUNT(*) FROM employees WHERE LEFT(name, 1) = 'A';                  -- 3

SELECT name, LENGTH(name) AS name_len
FROM employees
WHERE LENGTH(name) >= 13
ORDER BY name_len DESC, name;                                              -- 3 rows

-- 21
SELECT name || ' - ' || city          AS with_pipes,
       CONCAT(name, ' - ', city)      AS with_concat,
       CONCAT_WS(' - ', name, city)   AS with_ws
FROM employees
WHERE emp_id = 19;

-- 22
SELECT id,
       REGEXP_REPLACE(phone, '[^0-9]', '', 'g') AS digits,
       RIGHT(REGEXP_REPLACE(phone, '[^0-9]', '', 'g'), 10) AS last_10
FROM customers_raw
WHERE id IN (1, 5, 8);

SELECT LENGTH(REGEXP_REPLACE(phone, '[^0-9]', '', 'g')) AS digit_count, COUNT(*) AS customers
FROM customers_raw
GROUP BY 1
ORDER BY 1;

-- 23
SELECT id
FROM customers_raw
WHERE NOT COALESCE(LOWER(TRIM(email)) LIKE '%_@_%._%', FALSE)
ORDER BY id;                                                               -- 3, 4, 8


-- ===== Part C: Date functions =====
-- 24
SELECT TO_CHAR(order_date, 'Dy') AS weekday, COUNT(*) AS orders
FROM orders
GROUP BY TO_CHAR(order_date, 'Dy')
ORDER BY orders DESC;

SELECT order_id, order_date
FROM orders
WHERE EXTRACT(DOW FROM order_date) IN (0, 6);                              -- order 5 aur 21

-- 25
SELECT DATE_TRUNC('month', order_date)::date AS month, SUM(amount) AS revenue
FROM orders
GROUP BY 1
ORDER BY 1;

SELECT DATE_TRUNC('quarter', order_date)::date AS quarter_start, SUM(amount) AS revenue
FROM orders
GROUP BY 1
ORDER BY 1;

-- 26
SELECT TO_CHAR(DATE_TRUNC('month', order_date), 'Mon YYYY') AS month_label,
       SUM(amount) AS revenue
FROM orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY DATE_TRUNC('month', order_date);

-- 27
SELECT order_id,
       order_date,
       order_date + 30                          AS due_date,
       (order_date + INTERVAL '30 days')::date  AS due_date_2
FROM orders
WHERE order_id IN (1, 10, 25);

-- 28
SELECT order_id, DATE '2026-12-31' - order_date AS days_before
FROM orders
WHERE order_id IN (1, 12, 25);

SELECT MAX(order_date) - MIN(order_date) AS days_between FROM orders;      -- 268

-- 29
SELECT EXTRACT(YEAR FROM AGE(DATE '2026-12-31', hire_date)) AS tenure_years,
       COUNT(*) AS employees
FROM employees
GROUP BY 1
ORDER BY 1;

SELECT COUNT(*) AS five_plus_years
FROM employees
WHERE EXTRACT(YEAR FROM AGE(DATE '2026-12-31', hire_date)) >= 5;          -- 9

-- 30
SELECT order_id, order_date, amount
FROM orders
WHERE order_date >= DATE '2026-05-01' AND order_date < DATE '2026-06-01';  -- 3 rows, total 3360

SELECT COUNT(*) AS orders, SUM(amount) AS total
FROM orders
WHERE order_date > DATE '2026-09-30' - 90;                                 -- 7, 8540

SELECT COUNT(*) AS orders, SUM(amount) AS total
FROM orders
WHERE order_date >= DATE '2026-09-30' - 90;                                -- 8, 8910

-- 31
SELECT id, signup_date,
       (DATE_TRUNC('month', signup_date) + INTERVAL '1 month' - INTERVAL '1 day')::date AS month_end
FROM customers_raw
WHERE id IN (1, 2, 9);

SELECT DATE_TRUNC('month', signup_date)::date AS signup_month, COUNT(*) AS customers
FROM customers_raw
GROUP BY 1
ORDER BY 1;

-- 32
SELECT m::date AS month,
       COALESCE(SUM(o.amount), 0) AS revenue
FROM GENERATE_SERIES(DATE '2026-01-01', DATE '2026-12-01', INTERVAL '1 month') AS m
LEFT JOIN orders o
       ON DATE_TRUNC('month', o.order_date)::date = m::date
GROUP BY m
ORDER BY m;



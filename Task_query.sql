
USE northwind;

-- =================================================================
-- a. SELECT, WHERE, ORDER BY
-- Objective: Find all customers from the USA and order them by last name.
-- =================================================================
SELECT
  company,
  first_name,
  last_name,
  city,
  country_region
FROM
  customers
WHERE
  country_region = 'USA'
ORDER BY
  last_name;

-- b. Aggregate Functions (COUNT) & GROUP BY
-- Objective: Count the total number of orders managed by each employee.

SELECT
  CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
  COUNT(o.id) AS total_orders
FROM
  orders AS o
JOIN employees AS e
  ON o.employee_id = e.id
GROUP BY
  employee_name
ORDER BY
  total_orders DESC;

-- c. JOINS (INNER and LEFT)
-- INNER JOIN: List products and the quantities sold for a specific order (e.g., order_id = 30)
SELECT
  od.order_id,
  p.product_name,
  od.quantity,
  od.unit_price
FROM
  order_details AS od
INNER JOIN products AS p
  ON od.product_id = p.id
WHERE
  od.order_id = 30;

-- LEFT JOIN: Find all customers who have never placed an order.
SELECT
  c.id AS customer_id,
  c.company
FROM
  customers AS c
LEFT JOIN orders AS o
  ON c.id = o.customer_id
WHERE
  o.id IS NULL;


-- d. Subqueries & Aggregate Functions (AVG)
-- Objective: Find all products with a list price higher than the average price of all products.

SELECT
  product_name,
  list_price
FROM
  products
WHERE
  list_price > (
    SELECT
      AVG(list_price)
    FROM
      products
  );

-- e. Creating and Querying a View
-- Objective: Create a reusable view to show total revenue per product.
-- First, create the view
CREATE OR REPLACE VIEW product_revenue AS 
SELECT
  p.product_name,
  SUM(od.quantity * od.unit_price) AS total_revenue
FROM
  order_details AS od
JOIN products AS p
  ON od.product_id = p.id
GROUP BY
  p.product_name;

-- Second, query the new view to get the top 5 products by revenue
SELECT
  product_name,
  total_revenue
FROM
  product_revenue
ORDER BY
  total_revenue DESC
LIMIT 5;


-- f. Optimizing with an Index
-- Objective: Create an index to speed up searches for orders by customer.
-- Note: This command does not produce a visible output table.

CREATE INDEX idx_orders_customer_id ON orders (customer_id);
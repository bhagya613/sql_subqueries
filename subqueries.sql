-- Scalar subquery in WHERE
-- Get customers from the city with the most customers
SELECT *
FROM customers
WHERE city = (
    SELECT city
    FROM customers
    GROUP BY city
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

-- IN subquery
-- Customers who have placed at least one order
SELECT *
FROM customers
WHERE CustomerID IN (SELECT CustomerID FROM orders);

-- Correlated subquery in SELECT
-- Show each customer with total order count
SELECT c.CustomerID, c.Name,
  (SELECT COUNT(*) FROM orders o WHERE o.CustomerID = c.CustomerID) AS order_count
FROM customers c;

-- Derived table (FROM subquery)
-- List customers with order counts
SELECT c.Name, co.order_count
FROM customers c
JOIN (
    SELECT CustomerID, COUNT(*) AS order_count
    FROM orders
    GROUP BY CustomerID
) co ON c.CustomerID = co.CustomerID;

-- EXISTS subquery
-- Customers with at least one delivered order
SELECT *
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.CustomerID = c.CustomerID AND o.Status = 'Delivered'
);

-- Aggregation in WHERE subquery
-- Orders above the average order amount
SELECT *
FROM orders
WHERE Amount > (
    SELECT AVG(Amount) FROM orders
);

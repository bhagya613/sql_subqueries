# Subqueries & Nested Queries – Expected Results

## 1) Customers from city with most customers

| CustomerID | Name          | Email               | Phone       | City     |
|------------|--------------|---------------------|-------------|----------|
| 1          | Alice Johnson| alice@example.com   | 9876543210  | New York |


## 2) Customers who have placed at least one order

| CustomerID | Name          | Email               | Phone       | City        |
|------------|---------------|---------------------|-------------|-------------|
| 1          | Alice Johnson | alice@example.com   | 9876543210  | New York    |
| 2          | Bob Smith     | bob@example.com     | 9123456780  | Los Angeles |
| 3          | Carol Davis   | carol@example.com   | 9988776655  | Chicago     |

## 3) Each customer with total order count

| CustomerID | Name          | order_count |
|------------|---------------|-------------|
| 1          | Alice Johnson | 2           |
| 2          | Bob Smith     | 1           |
| 3          | Carol Davis   | 1           |
| 4          | David Miller  | 0           |

## 4) Customers with order counts (FROM subquery)

| Name          | order_count |
|---------------|-------------|
| Alice Johnson | 2           |
| Bob Smith     | 1           |
| Carol Davis   | 1           |

## 5) Customers with at least one delivered order

| CustomerID | Name          | Email               | Phone       | City        |
|------------|---------------|---------------------|-------------|-------------|
| 1          | Alice Johnson | alice@example.com   | 9876543210  | New York    |
| 2          | Bob Smith     | bob@example.com     | 9123456780  | Los Angeles |

## 6) Orders above average amount

| OrderID | CustomerID | Product | Amount   | Order_Date  | Quantity | Status    |
|---------|------------|---------|----------|-------------|----------|-----------|
| 101     | 1          | Laptop  | 1200.00  | 2024-05-10  | 1        | Delivered |

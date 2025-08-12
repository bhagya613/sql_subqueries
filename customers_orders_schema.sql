create table Customers (
CustomerID int primary key auto_increment,
Name varchar(50),
Email varchar(100),
phone varchar(15),
city varchar(50)
);

create table Orders (
OrderID int primary key auto_increment,
CustomerID int,
Product varchar(50),
Amount decimal(10,2),
order_date date,
Quantity int,
status varchar(20)
);

insert into customers (customerID,Name,Email,phone,city)
values(1, 'Alice Johnson', 'alice@example.com', '9876543210', 'New York'),
(2, 'Bob Smith', 'bob@example.com', '9123456780', 'Los Angeles'),
(3, 'Carol Davis', 'carol@example.com', '9988776655', 'Chicago'),
(4, 'David Miller', 'david@example.com', '9001122334', 'Houston');

INSERT INTO orders (OrderID, CustomerID, Product, Amount, Order_Date, Quantity, Status) VALUES
(101, 1, 'Laptop', 1200.00, '2024-05-10', 1, 'Delivered'),
(102, 1, 'Mouse', 25.50, '2024-05-15', 2, 'Shipped'),
(103, 2, 'Keyboard', 45.00, '2024-06-02', 1, 'Delivered'),
(104, 3, 'Monitor', 300.00, '2024-06-18', 1, 'Cancelled'),
(105, 5, 'Headphones', 75.00, '2024-07-03', 1, 'Pending'); 
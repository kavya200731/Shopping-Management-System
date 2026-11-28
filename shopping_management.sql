mysql> CREATE DATABASE shopping_management;
Query OK, 1 row affected (0.02 sec)

mysql> USE shopping_management;
Database changed
mysql> SHOW DATABASES;
+---------------------+
| Database            |
+---------------------+
| companydb           |
| food                |
| form                |
| forms               |
| hospital_db         |
| information_schema  |
| mysql               |
| office              |
| performance_schema  |
| shopping_management |
| student             |
| student_db          |
| sys                 |
+---------------------+
13 rows in set (0.01 sec)

mysql> -- 1. Create Products Table
mysql> CREATE TABLE products (
    ->     product_id INT PRIMARY KEY,
    ->     product_name VARCHAR(100) NOT NULL,
    ->     category VARCHAR(50) NOT NULL,
    ->     price DECIMAL(10,2) NOT NULL,
    ->     stock_quantity INT NOT NULL DEFAULT 0,
    ->     supplier VARCHAR(100),
    ->     created_date DATE,
    ->     CHECK (price >= 0),
    ->     CHECK (stock_quantity >= 0)
    -> );
Query OK, 0 rows affected (0.11 sec)

mysql>
mysql> -- 2. Create Customers Table
mysql> CREATE TABLE customers (
    ->     customer_id INT PRIMARY KEY,
    ->     customer_name VARCHAR(100) NOT NULL,
    ->     email VARCHAR(100) UNIQUE NOT NULL,
    ->     city VARCHAR(50),
    ->     age INT,
    ->     registration_date DATE,
    ->     CHECK (age >= 18)
    -> );
Query OK, 0 rows affected (0.09 sec)

mysql>
mysql> -- 3. Create Sales Table
mysql> CREATE TABLE sales (
    ->     sale_id INT PRIMARY KEY,
    ->     customer_id INT NOT NULL,
    ->     product_id INT NOT NULL,
    ->     quantity INT NOT NULL,
    ->     total_amount DECIMAL(10,2) NOT NULL,
    ->     payment_mode VARCHAR(30) DEFAULT 'Cash',
    ->     sale_date DATE,
    ->     FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    ->     FOREIGN KEY (product_id) REFERENCES products(product_id),
    ->     CHECK (quantity > 0),
    ->     CHECK (total_amount >= 0)
    -> );
Query OK, 0 rows affected (0.11 sec)

mysql> SHOW TABLES;
+-------------------------------+
| Tables_in_shopping_management |
+-------------------------------+
| customers                     |
| products                      |
| sales                         |
+-------------------------------+
3 rows in set (0.00 sec)

mysql> DESC products;
+----------------+---------------+------+-----+---------+-------+
| Field          | Type          | Null | Key | Default | Extra |
+----------------+---------------+------+-----+---------+-------+
| product_id     | int           | NO   | PRI | NULL    |       |
| product_name   | varchar(100)  | NO   |     | NULL    |       |
| category       | varchar(50)   | NO   |     | NULL    |       |
| price          | decimal(10,2) | NO   |     | NULL    |       |
| stock_quantity | int           | NO   |     | 0       |       |
| supplier       | varchar(100)  | YES  |     | NULL    |       |
| created_date   | date          | YES  |     | NULL    |       |
+----------------+---------------+------+-----+---------+-------+
7 rows in set (0.01 sec)

mysql> DESC customers;
+-------------------+--------------+------+-----+---------+-------+
| Field             | Type         | Null | Key | Default | Extra |
+-------------------+--------------+------+-----+---------+-------+
| customer_id       | int          | NO   | PRI | NULL    |       |
| customer_name     | varchar(100) | NO   |     | NULL    |       |
| email             | varchar(100) | NO   | UNI | NULL    |       |
| city              | varchar(50)  | YES  |     | NULL    |       |
| age               | int          | YES  |     | NULL    |       |
| registration_date | date         | YES  |     | NULL    |       |
+-------------------+--------------+------+-----+---------+-------+
6 rows in set (0.00 sec)

mysql> DESC sales;
+--------------+---------------+------+-----+---------+-------+
| Field        | Type          | Null | Key | Default | Extra |
+--------------+---------------+------+-----+---------+-------+
| sale_id      | int           | NO   | PRI | NULL    |       |
| customer_id  | int           | NO   | MUL | NULL    |       |
| product_id   | int           | NO   | MUL | NULL    |       |
| quantity     | int           | NO   |     | NULL    |       |
| total_amount | decimal(10,2) | NO   |     | NULL    |       |
| payment_mode | varchar(30)   | YES  |     | Cash    |       |
| sale_date    | date          | YES  |     | NULL    |       |
+--------------+---------------+------+-----+---------+-------+
7 rows in set (0.01 sec)

mysql> USE shopping_management;
Database changed
mysql> INSERT INTO products
    -> (product_id, product_name, category, price, stock_quantity, supplier, created_date)
    -> VALUES
    -> (1, 'Samsung Phone', 'Electronics', 25000, 15, 'Samsung Tech', '2026-01-10'),
    -> (2, 'iPhone', 'Electronics', 65000, 8, 'Apple Tech', '2026-01-12'),
    -> (3, 'Laptop', 'Electronics', 55000, 12, 'Dell Tech', '2026-01-15'),
    -> (4, 'Smart Watch', 'Electronics', 5000, 20, 'Boat Tech', '2026-02-01'),
    -> (5, 'Headphone', 'Electronics', 1500, 25, 'Sony Tech', '2026-02-05'),
    -> (6, 'Office Chair', 'Furniture', 4500, 10, 'Home Comfort', '2026-02-10'),
    -> (7, 'Wooden Table', 'Furniture', 8000, 7, 'Wood House', '2026-02-15'),
    -> (8, 'Sofa', 'Furniture', 18000, 5, 'Royal Furniture', '2026-03-01'),
    -> (9, 'T Shirt', 'Clothing', 800, 30, 'Fashion World', '2026-03-05'),
    -> (10, 'Jeans', 'Clothing', 2000, 18, 'Style Wear', '2026-03-10'),
    -> (11, 'Shoes', 'Clothing', 3500, 14, 'Nike Store', '2026-03-15'),
    -> (12, 'Shirt', 'Clothing', 1200, 22, 'Fashion Tech', '2026-04-01'),
    -> (13, 'School Bag', 'Accessories', 900, 16, 'Bag House', '2026-04-05'),
    -> (14, 'Sunglasses', 'Accessories', 2500, 9, 'Vision Tech', '2026-04-10');
Query OK, 14 rows affected (0.04 sec)
Records: 14  Duplicates: 0  Warnings: 0

mysql>
mysql> -- Insert one record using selected columns
mysql> INSERT INTO products
    -> (product_id, product_name, category, price, supplier, created_date)
    -> VALUES
    -> (15, 'Water Bottle', 'Accessories', 500, 'Aqua Store', '2026-04-15');
Query OK, 1 row affected (0.01 sec)

mysql> INSERT INTO customers
    -> (customer_id, customer_name, email, city, age, registration_date)
    -> VALUES
    -> (1, 'Anjali', 'anjali@gmail.com', 'Bangalore', 22, '2026-01-01'),
    -> (2, 'Rahul', 'rahul@gmail.com', 'Chennai', 25, '2026-01-05'),
    -> (3, 'Kavya', 'kavya@gmail.com', 'Mysore', 21, '2026-01-10'),
    -> (4, 'Priya', 'priya@gmail.com', 'Hyderabad', 24, '2026-01-15'),
    -> (5, 'Arjun', 'arjun@gmail.com', 'Bangalore', 28, '2026-01-20'),
    -> (6, 'Sneha', 'sneha@gmail.com', 'Chennai', 23, '2026-02-01'),
    -> (7, 'Kiran', 'kiran@gmail.com', 'Mysore', 26, '2026-02-05'),
    -> (8, 'Divya', 'divya@gmail.com', 'Delhi', 22, '2026-02-10'),
    -> (9, 'Rohit', 'rohit@gmail.com', 'Bangalore', 27, '2026-02-15'),
    -> (10, 'Meena', 'meena@gmail.com', 'Chennai', 29, '2026-02-20'),
    -> (11, 'Akhil', 'akhil@gmail.com', 'Mumbai', 25, '2026-03-01'),
    -> (12, 'Pooja', 'pooja@gmail.com', 'Hyderabad', 20, '2026-03-05'),
    -> (13, 'Varun', 'varun@gmail.com', 'Pune', 30, '2026-03-10'),
    -> (14, 'Harika', 'harika@gmail.com', 'Mysore', 24, '2026-03-15'),
    -> (15, 'Manoj', 'manoj@gmail.com', 'Delhi', 28, '2026-03-20');
Query OK, 15 rows affected (0.01 sec)
Records: 15  Duplicates: 0  Warnings: 0

mysql> INSERT INTO sales
    -> (sale_id, customer_id, product_id, quantity, total_amount, payment_mode, sale_date)
    -> VALUES
    -> (1, 1, 1, 1, 25000, 'UPI', '2026-01-10'),
    -> (2, 2, 2, 1, 65000, 'Card', '2026-01-12'),
    -> (3, 3, 3, 1, 55000, 'Cash', '2026-01-15'),
    -> (4, 4, 4, 2, 10000, 'UPI', '2026-01-20'),
    -> (5, 5, 5, 2, 3000, 'Card', '2026-02-01'),
    -> (6, 6, 6, 1, 4500, 'Cash', '2026-02-05'),
    -> (7, 7, 7, 1, 8000, 'UPI', '2026-02-10'),
    -> (8, 8, 8, 1, 18000, 'Card', '2026-02-15'),
    -> (9, 9, 9, 3, 2400, 'Cash', '2026-02-20'),
    -> (10, 10, 10, 2, 4000, 'UPI', '2026-03-01'),
    -> (11, 1, 3, 1, 55000, 'Card', '2026-03-05'),
    -> (12, 2, 1, 2, 50000, 'Cash', '2026-03-10'),
    -> (13, 3, 4, 1, 5000, 'UPI', '2026-03-15'),
    -> (14, 4, 5, 3, 4500, 'Card', '2026-03-20'),
    -> (15, 5, 6, 2, 9000, 'Cash', '2026-04-01'),
    -> (16, 6, 7, 1, 8000, 'UPI', '2026-04-05'),
    -> (17, 7, 9, 2, 1600, 'Card', '2026-04-10'),
    -> (18, 8, 11, 1, 3500, 'Cash', '2026-04-15'),
    -> (19, 9, 12, 2, 2400, 'UPI', '2026-04-20'),
    -> (20, 10, 13, 2, 1800, 'Card', '2026-05-01'),
    -> (21, 11, 14, 1, 2500, 'Cash', '2026-05-05'),
    -> (22, 12, 2, 1, 65000, 'UPI', '2026-05-10'),
    -> (23, 13, 3, 1, 55000, 'Card', '2026-05-15'),
    -> (24, 1, 8, 1, 18000, 'Cash', '2026-06-01'),
    -> (25, 2, 10, 1, 2000, 'UPI', '2026-06-05');
Query OK, 25 rows affected (0.01 sec)
Records: 25  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM products;
+------------+---------------+-------------+----------+----------------+-----------------+--------------+
| product_id | product_name  | category    | price    | stock_quantity | supplier        | created_date |
+------------+---------------+-------------+----------+----------------+-----------------+--------------+
|          1 | Samsung Phone | Electronics | 25000.00 |             15 | Samsung Tech    | 2026-01-10   |
|          2 | iPhone        | Electronics | 65000.00 |              8 | Apple Tech      | 2026-01-12   |
|          3 | Laptop        | Electronics | 55000.00 |             12 | Dell Tech       | 2026-01-15   |
|          4 | Smart Watch   | Electronics |  5000.00 |             20 | Boat Tech       | 2026-02-01   |
|          5 | Headphone     | Electronics |  1500.00 |             25 | Sony Tech       | 2026-02-05   |
|          6 | Office Chair  | Furniture   |  4500.00 |             10 | Home Comfort    | 2026-02-10   |
|          7 | Wooden Table  | Furniture   |  8000.00 |              7 | Wood House      | 2026-02-15   |
|          8 | Sofa          | Furniture   | 18000.00 |              5 | Royal Furniture | 2026-03-01   |
|          9 | T Shirt       | Clothing    |   800.00 |             30 | Fashion World   | 2026-03-05   |
|         10 | Jeans         | Clothing    |  2000.00 |             18 | Style Wear      | 2026-03-10   |
|         11 | Shoes         | Clothing    |  3500.00 |             14 | Nike Store      | 2026-03-15   |
|         12 | Shirt         | Clothing    |  1200.00 |             22 | Fashion Tech    | 2026-04-01   |
|         13 | School Bag    | Accessories |   900.00 |             16 | Bag House       | 2026-04-05   |
|         14 | Sunglasses    | Accessories |  2500.00 |              9 | Vision Tech     | 2026-04-10   |
|         15 | Water Bottle  | Accessories |   500.00 |              0 | Aqua Store      | 2026-04-15   |
+------------+---------------+-------------+----------+----------------+-----------------+--------------+
15 rows in set (0.00 sec)

mysql> SELECT * FROM customers;
+-------------+---------------+------------------+-----------+------+-------------------+
| customer_id | customer_name | email            | city      | age  | registration_date |
+-------------+---------------+------------------+-----------+------+-------------------+
|           1 | Anjali        | anjali@gmail.com | Bangalore |   22 | 2026-01-01        |
|           2 | Rahul         | rahul@gmail.com  | Chennai   |   25 | 2026-01-05        |
|           3 | Kavya         | kavya@gmail.com  | Mysore    |   21 | 2026-01-10        |
|           4 | Priya         | priya@gmail.com  | Hyderabad |   24 | 2026-01-15        |
|           5 | Arjun         | arjun@gmail.com  | Bangalore |   28 | 2026-01-20        |
|           6 | Sneha         | sneha@gmail.com  | Chennai   |   23 | 2026-02-01        |
|           7 | Kiran         | kiran@gmail.com  | Mysore    |   26 | 2026-02-05        |
|           8 | Divya         | divya@gmail.com  | Delhi     |   22 | 2026-02-10        |
|           9 | Rohit         | rohit@gmail.com  | Bangalore |   27 | 2026-02-15        |
|          10 | Meena         | meena@gmail.com  | Chennai   |   29 | 2026-02-20        |
|          11 | Akhil         | akhil@gmail.com  | Mumbai    |   25 | 2026-03-01        |
|          12 | Pooja         | pooja@gmail.com  | Hyderabad |   20 | 2026-03-05        |
|          13 | Varun         | varun@gmail.com  | Pune      |   30 | 2026-03-10        |
|          14 | Harika        | harika@gmail.com | Mysore    |   24 | 2026-03-15        |
|          15 | Manoj         | manoj@gmail.com  | Delhi     |   28 | 2026-03-20        |
+-------------+---------------+------------------+-----------+------+-------------------+
15 rows in set (0.00 sec)

mysql> SELECT * FROM sales;
+---------+-------------+------------+----------+--------------+--------------+------------+
| sale_id | customer_id | product_id | quantity | total_amount | payment_mode | sale_date  |
+---------+-------------+------------+----------+--------------+--------------+------------+
|       1 |           1 |          1 |        1 |     25000.00 | UPI          | 2026-01-10 |
|       2 |           2 |          2 |        1 |     65000.00 | Card         | 2026-01-12 |
|       3 |           3 |          3 |        1 |     55000.00 | Cash         | 2026-01-15 |
|       4 |           4 |          4 |        2 |     10000.00 | UPI          | 2026-01-20 |
|       5 |           5 |          5 |        2 |      3000.00 | Card         | 2026-02-01 |
|       6 |           6 |          6 |        1 |      4500.00 | Cash         | 2026-02-05 |
|       7 |           7 |          7 |        1 |      8000.00 | UPI          | 2026-02-10 |
|       8 |           8 |          8 |        1 |     18000.00 | Card         | 2026-02-15 |
|       9 |           9 |          9 |        3 |      2400.00 | Cash         | 2026-02-20 |
|      10 |          10 |         10 |        2 |      4000.00 | UPI          | 2026-03-01 |
|      11 |           1 |          3 |        1 |     55000.00 | Card         | 2026-03-05 |
|      12 |           2 |          1 |        2 |     50000.00 | Cash         | 2026-03-10 |
|      13 |           3 |          4 |        1 |      5000.00 | UPI          | 2026-03-15 |
|      14 |           4 |          5 |        3 |      4500.00 | Card         | 2026-03-20 |
|      15 |           5 |          6 |        2 |      9000.00 | Cash         | 2026-04-01 |
|      16 |           6 |          7 |        1 |      8000.00 | UPI          | 2026-04-05 |
|      17 |           7 |          9 |        2 |      1600.00 | Card         | 2026-04-10 |
|      18 |           8 |         11 |        1 |      3500.00 | Cash         | 2026-04-15 |
|      19 |           9 |         12 |        2 |      2400.00 | UPI          | 2026-04-20 |
|      20 |          10 |         13 |        2 |      1800.00 | Card         | 2026-05-01 |
|      21 |          11 |         14 |        1 |      2500.00 | Cash         | 2026-05-05 |
|      22 |          12 |          2 |        1 |     65000.00 | UPI          | 2026-05-10 |
|      23 |          13 |          3 |        1 |     55000.00 | Card         | 2026-05-15 |
|      24 |           1 |          8 |        1 |     18000.00 | Cash         | 2026-06-01 |
|      25 |           2 |         10 |        1 |      2000.00 | UPI          | 2026-06-05 |
+---------+-------------+------------+----------+--------------+--------------+------------+
25 rows in set (0.00 sec)

mysql> SELECT COUNT(*) FROM products;
+----------+
| COUNT(*) |
+----------+
|       15 |
+----------+
1 row in set (0.01 sec)

mysql> SELECT COUNT(*) FROM customers;
+----------+
| COUNT(*) |
+----------+
|       15 |
+----------+
1 row in set (0.00 sec)

mysql> SELECT COUNT(*) FROM sales;
+----------+
| COUNT(*) |
+----------+
|       25 |
+----------+
1 row in set (0.00 sec)

mysql> SELECT * FROM products
    -> WHERE stock_quantity < 10;
+------------+--------------+-------------+----------+----------------+-----------------+--------------+
| product_id | product_name | category    | price    | stock_quantity | supplier        | created_date |
+------------+--------------+-------------+----------+----------------+-----------------+--------------+
|          2 | iPhone       | Electronics | 65000.00 |              8 | Apple Tech      | 2026-01-12   |
|          7 | Wooden Table | Furniture   |  8000.00 |              7 | Wood House      | 2026-02-15   |
|          8 | Sofa         | Furniture   | 18000.00 |              5 | Royal Furniture | 2026-03-01   |
|         14 | Sunglasses   | Accessories |  2500.00 |              9 | Vision Tech     | 2026-04-10   |
|         15 | Water Bottle | Accessories |   500.00 |              0 | Aqua Store      | 2026-04-15   |
+------------+--------------+-------------+----------+----------------+-----------------+--------------+
5 rows in set (0.00 sec)

mysql> SELECT * FROM products
    -> WHERE category = 'Electronics'
    -> AND price > 10000;
+------------+---------------+-------------+----------+----------------+--------------+--------------+
| product_id | product_name  | category    | price    | stock_quantity | supplier     | created_date |
+------------+---------------+-------------+----------+----------------+--------------+--------------+
|          1 | Samsung Phone | Electronics | 25000.00 |             15 | Samsung Tech | 2026-01-10   |
|          2 | iPhone        | Electronics | 65000.00 |              8 | Apple Tech   | 2026-01-12   |
|          3 | Laptop        | Electronics | 55000.00 |             12 | Dell Tech    | 2026-01-15   |
+------------+---------------+-------------+----------+----------------+--------------+--------------+
3 rows in set (0.00 sec)

mysql> SELECT * FROM products
    -> WHERE category = 'Electronics'
    -> OR category = 'Furniture';
+------------+---------------+-------------+----------+----------------+-----------------+--------------+
| product_id | product_name  | category    | price    | stock_quantity | supplier        | created_date |
+------------+---------------+-------------+----------+----------------+-----------------+--------------+
|          1 | Samsung Phone | Electronics | 25000.00 |             15 | Samsung Tech    | 2026-01-10   |
|          2 | iPhone        | Electronics | 65000.00 |              8 | Apple Tech      | 2026-01-12   |
|          3 | Laptop        | Electronics | 55000.00 |             12 | Dell Tech       | 2026-01-15   |
|          4 | Smart Watch   | Electronics |  5000.00 |             20 | Boat Tech       | 2026-02-01   |
|          5 | Headphone     | Electronics |  1500.00 |             25 | Sony Tech       | 2026-02-05   |
|          6 | Office Chair  | Furniture   |  4500.00 |             10 | Home Comfort    | 2026-02-10   |
|          7 | Wooden Table  | Furniture   |  8000.00 |              7 | Wood House      | 2026-02-15   |
|          8 | Sofa          | Furniture   | 18000.00 |              5 | Royal Furniture | 2026-03-01   |
+------------+---------------+-------------+----------+----------------+-----------------+--------------+
8 rows in set (0.00 sec)

mysql> SELECT * FROM products
    -> WHERE NOT category = 'Clothing';
+------------+---------------+-------------+----------+----------------+-----------------+--------------+
| product_id | product_name  | category    | price    | stock_quantity | supplier        | created_date |
+------------+---------------+-------------+----------+----------------+-----------------+--------------+
|          1 | Samsung Phone | Electronics | 25000.00 |             15 | Samsung Tech    | 2026-01-10   |
|          2 | iPhone        | Electronics | 65000.00 |              8 | Apple Tech      | 2026-01-12   |
|          3 | Laptop        | Electronics | 55000.00 |             12 | Dell Tech       | 2026-01-15   |
|          4 | Smart Watch   | Electronics |  5000.00 |             20 | Boat Tech       | 2026-02-01   |
|          5 | Headphone     | Electronics |  1500.00 |             25 | Sony Tech       | 2026-02-05   |
|          6 | Office Chair  | Furniture   |  4500.00 |             10 | Home Comfort    | 2026-02-10   |
|          7 | Wooden Table  | Furniture   |  8000.00 |              7 | Wood House      | 2026-02-15   |
|          8 | Sofa          | Furniture   | 18000.00 |              5 | Royal Furniture | 2026-03-01   |
|         13 | School Bag    | Accessories |   900.00 |             16 | Bag House       | 2026-04-05   |
|         14 | Sunglasses    | Accessories |  2500.00 |              9 | Vision Tech     | 2026-04-10   |
|         15 | Water Bottle  | Accessories |   500.00 |              0 | Aqua Store      | 2026-04-15   |
+------------+---------------+-------------+----------+----------------+-----------------+--------------+
11 rows in set (0.00 sec)

mysql> SELECT COUNT(*) FROM products;
+----------+
| COUNT(*) |
+----------+
|       15 |
+----------+
1 row in set (0.00 sec)

mysql> SELECT DISTINCT category FROM products;
+-------------+
| category    |
+-------------+
| Electronics |
| Furniture   |
| Clothing    |
| Accessories |
+-------------+
4 rows in set (0.00 sec)

mysql> SELECT * FROM products
    -> WHERE stock_quantity < 10;
+------------+--------------+-------------+----------+----------------+-----------------+--------------+
| product_id | product_name | category    | price    | stock_quantity | supplier        | created_date |
+------------+--------------+-------------+----------+----------------+-----------------+--------------+
|          2 | iPhone       | Electronics | 65000.00 |              8 | Apple Tech      | 2026-01-12   |
|          7 | Wooden Table | Furniture   |  8000.00 |              7 | Wood House      | 2026-02-15   |
|          8 | Sofa         | Furniture   | 18000.00 |              5 | Royal Furniture | 2026-03-01   |
|         14 | Sunglasses   | Accessories |  2500.00 |              9 | Vision Tech     | 2026-04-10   |
|         15 | Water Bottle | Accessories |   500.00 |              0 | Aqua Store      | 2026-04-15   |
+------------+--------------+-------------+----------+----------------+-----------------+--------------+
5 rows in set (0.00 sec)

mysql> SELECT * FROM products
    -> ORDER BY price ASC;
+------------+---------------+-------------+----------+----------------+-----------------+--------------+
| product_id | product_name  | category    | price    | stock_quantity | supplier        | created_date |
+------------+---------------+-------------+----------+----------------+-----------------+--------------+
|         15 | Water Bottle  | Accessories |   500.00 |              0 | Aqua Store      | 2026-04-15   |
|          9 | T Shirt       | Clothing    |   800.00 |             30 | Fashion World   | 2026-03-05   |
|         13 | School Bag    | Accessories |   900.00 |             16 | Bag House       | 2026-04-05   |
|         12 | Shirt         | Clothing    |  1200.00 |             22 | Fashion Tech    | 2026-04-01   |
|          5 | Headphone     | Electronics |  1500.00 |             25 | Sony Tech       | 2026-02-05   |
|         10 | Jeans         | Clothing    |  2000.00 |             18 | Style Wear      | 2026-03-10   |
|         14 | Sunglasses    | Accessories |  2500.00 |              9 | Vision Tech     | 2026-04-10   |
|         11 | Shoes         | Clothing    |  3500.00 |             14 | Nike Store      | 2026-03-15   |
|          6 | Office Chair  | Furniture   |  4500.00 |             10 | Home Comfort    | 2026-02-10   |
|          4 | Smart Watch   | Electronics |  5000.00 |             20 | Boat Tech       | 2026-02-01   |
|          7 | Wooden Table  | Furniture   |  8000.00 |              7 | Wood House      | 2026-02-15   |
|          8 | Sofa          | Furniture   | 18000.00 |              5 | Royal Furniture | 2026-03-01   |
|          1 | Samsung Phone | Electronics | 25000.00 |             15 | Samsung Tech    | 2026-01-10   |
|          3 | Laptop        | Electronics | 55000.00 |             12 | Dell Tech       | 2026-01-15   |
|          2 | iPhone        | Electronics | 65000.00 |              8 | Apple Tech      | 2026-01-12   |
+------------+---------------+-------------+----------+----------------+-----------------+--------------+
15 rows in set (0.00 sec)

mysql> git status
    -> git push -u origin main
    -> exit;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'git status
git push -u origin main
exit' at line 1
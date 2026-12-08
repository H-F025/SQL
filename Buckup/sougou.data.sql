mysql> CREATE DATABASE sql_sougou1 CHARACTER SET utf8mb4;
-- Query OK, 1 row affected (0.10 sec)

mysql> USE sql_sougou1
-- Database changed

mysql> DROP TABLE IF EXISTS users;
-- Query OK, 0 rows affected (0.06 sec)

mysql> DROP TABLE IF EXISTS products;
-- Query OK, 0 rows affected (0.06 sec)

mysql> DROP TABLE IF EXISTS orders;
-- Query OK, 0 rows affected (0.14 sec)

mysql> CREATE TABLE users (
    ->     id INT PRIMARY KEY AUTO_INCREMENT,
    ->     name VARCHAR(50),
    ->     email VARCHAR(100) UNIQUE,
    ->     created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    ->     updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    -> );
-- Query OK, 0 rows affected (0.10 sec)

mysql> CREATE TABLE products (
    ->     id INT PRIMARY KEY AUTO_INCREMENT,
    ->     name VARCHAR(100),
    ->     price INT,
    ->     stock INT,
    ->     created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    ->     updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    -> );
-- Query OK, 0 rows affected (0.08 sec)

mysql> CREATE TABLE orders (
    ->     id INT PRIMARY KEY AUTO_INCREMENT,
    ->     user_id INT,
    ->     product_id INT,
    ->     quantity INT,
    ->     order_date DATE DEFAULT (CURRENT_DATE),
    ->     created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    ->     updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    ->     FOREIGN KEY (user_id) REFERENCES users(id),
    ->     FOREIGN KEY (product_id) REFERENCES products(id)
    -> );
-- Query OK, 0 rows affected (0.12 sec)

mysql> INSERT INTO users (name, email) VALUES
    -> ('田中太郎', 'tanaka@example.com'),
    -> ('佐藤花子', 'sato@example.com'),
    -> ('山本次郎', 'yamamoto@example.com');
Query OK, 3 rows affected (0.02 sec)
-- Records: 3  Duplicates: 0  Warnings: 0

mysql> INSERT INTO products (name, price, stock) VALUES
    -> ('ノートパソコン', 120000, 20),
    -> ('スマートフォン', 80000, 15),
    -> ('タブレット', 60000, 30);
Query OK, 3 rows affected (0.01 sec)
-- Records: 3  Duplicates: 0  Warnings: 0

mysql> INSERT INTO orders (user_id, product_id, quantity) VALUES
    -> (1, 1, 2),
    -> (2, 2, 1),
    -> (3, 3, 3);
Query OK, 3 rows affected (0.01 sec)
-- Records: 3  Duplicates: 0  Warnings: 0
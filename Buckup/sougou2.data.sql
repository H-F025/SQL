mysql> CREATE DATABASE IF NOT EXISTS sql_sougou2 CHARACTER SET utf8mb4;
-- Query OK, 1 row affected (0.08 sec)

mysql> USE sql_sougou2
-- Database changed
mysql> DROP TABLE IF EXISTS assignments;
-- Query OK, 0 rows affected, 1 warning (0.01 sec)

mysql> DROP TABLE IF EXISTS projects;
-- Query OK, 0 rows affected, 1 warning (0.01 sec)

mysql> DROP TABLE IF EXISTS employees;
-- Query OK, 0 rows affected, 1 warning (0.01 sec)

mysql> CREATE TABLE employees (
    ->     id INT AUTO_INCREMENT PRIMARY KEY,
    ->     name VARCHAR(50),
    ->     position VARCHAR(50),
    ->     salary INT,
    ->     created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    ->     updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    -> ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
-- Query OK, 0 rows affected (0.09 sec)

mysql> CREATE TABLE projects (
    ->     id INT AUTO_INCREMENT PRIMARY KEY,
    ->     name VARCHAR(100),
    ->     budget INT,
    ->     created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    ->     updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    -> ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
-- Query OK, 0 rows affected (0.12 sec)

mysql> CREATE TABLE assignments (
    ->     id INT AUTO_INCREMENT PRIMARY KEY,
    ->     employee_id INT,
    ->     project_id INT,
    ->     hours INT,
    ->     created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    ->     updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    ->     FOREIGN KEY (employee_id) REFERENCES employees(id),
    ->     FOREIGN KEY (project_id) REFERENCES projects(id)
    -> ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
-- Query OK, 0 rows affected (0.17 sec)

mysql> INSERT INTO employees (name, position, salary) VALUES
    -> ('山田太郎', 'マネージャー', 700000),
    -> ('佐藤花子', 'エンジニア', 500000),
    -> ('鈴木次郎', 'エンジニア', 500000);
-- Query OK, 3 rows affected (0.09 sec)
-- Records: 3  Duplicates: 0  Warnings: 0

mysql> INSERT INTO projects (name, budget) VALUES
    -> ('新製品開発', 10000000),
    -> ('マーケティング戦略', 5000000);
-- Query OK, 2 rows affected (0.02 sec)
-- Records: 2  Duplicates: 0  Warnings: 0

mysql> INSERT INTO assignments (employee_id, project_id, hours) VALUES
    -> (
    ->     (SELECT id FROM employees WHERE name = '山田太郎'),
    ->     (SELECT id FROM projects WHERE name = '新製品開発'),
    ->     100
    -> ),
    -> (
    ->     (SELECT id FROM employees WHERE name = '佐藤花子'),
    ->     (SELECT id FROM projects WHERE name = '新製品開発'),
    ->     150
    -> ),
    -> (
    ->     (SELECT id FROM employees WHERE name = '鈴木次郎'),
    ->     (SELECT id FROM projects WHERE name = 'マーケティング戦略'),
    ->     200
    -> );
-- Query OK, 3 rows affected (0.17 sec)
-- Records: 3  Duplicates: 0  Warnings: 0
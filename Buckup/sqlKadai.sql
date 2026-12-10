mysql> CREATE DATABASE IF NOT EXISTS sql_kadai1 DEFAULT CHARACTER SET utf8mb4;
Query OK, 1 row affected, 1 warning (0.01 sec)

mysql> USE sql_kadai1;
Database changed
mysql> DROP TABLE IF EXISTS project;
Query OK, 0 rows affected, 1 warning (0.03 sec)

mysql> DROP TABLE IF EXISTS employee;
Query OK, 0 rows affected, 1 warning (0.01 sec)

mysql> DROP TABLE IF EXISTS department;
Query OK, 0 rows affected, 1 warning (0.00 sec)

mysql> CREATE TABLE employee (
    ->     id INT AUTO_INCREMENT PRIMARY KEY,
    ->     name VARCHAR(50) NOT NULL,
    ->     age INT NOT NULL,
    ->     job VARCHAR(50),
    ->     sal INT,
    ->     department_id INT
    -> );
Query OK, 0 rows affected (0.11 sec)

mysql> CREATE TABLE department (
    ->     id INT AUTO_INCREMENT PRIMARY KEY,
    ->     department_name VARCHAR(50) NOT NULL
    -> );
Query OK, 0 rows affected (0.06 sec)

mysql> CREATE TABLE project (
    ->     id INT AUTO_INCREMENT PRIMARY KEY,
    ->     project_name VARCHAR(100) NOT NULL,
    ->     employee_id INT,
    ->     FOREIGN KEY (employee_id) REFERENCES employee(id)
    -> );
Query OK, 0 rows affected (0.06 sec)

mysql> INSERT INTO employee (name, age, job, sal, department_id) VALUES
    -> ('松田', 65, '社長', 950000, 1),
    -> ('山田', 43, '部長', 680000, 2),
    -> ('北條', 30, '営業マネージャー', 600000, 3),
    -> ('佐藤', 28, 'エンジニア', 500000, 2),
    -> ('鈴木', 35, 'エンジニア', 550000, 2);
Query OK, 5 rows affected (0.04 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> INSERT INTO department (department_name) VALUES
    -> ('経営管理部'),
    -> ('技術部'),
    -> ('営業部');
Query OK, 3 rows affected (0.02 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql> INSERT INTO project (project_name, employee_id) VALUES
    -> ('新規開発プロジェクト', 4),
    -> ('マーケティングキャンペーン', 3),
    -> ('製品改善プロジェクト', 5);
Query OK, 3 rows affected (0.02 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql> SHOW TABLES;
+----------------------+
| Tables_in_sql_kadai1 |
+----------------------+
| department           |
| employee             |
| project              |
+----------------------+
3 rows in set (0.01 sec)

mysql> DESCRIBE employee;
+---------------+-------------+------+-----+---------+----------------+
| Field         | Type        | Null | Key | Default | Extra          |
+---------------+-------------+------+-----+---------+----------------+
| id            | int         | NO   | PRI | NULL    | auto_increment |
| name          | varchar(50) | NO   |     | NULL    |                |
| age           | int         | NO   |     | NULL    |                |
| job           | varchar(50) | YES  |     | NULL    |                |
| sal           | int         | YES  |     | NULL    |                |
| department_id | int         | YES  |     | NULL    |                |
+---------------+-------------+------+-----+---------+----------------+
6 rows in set (0.02 sec)

mysql> DESCRIBE department;
+-----------------+-------------+------+-----+---------+----------------+
| Field           | Type        | Null | Key | Default | Extra          |
+-----------------+-------------+------+-----+---------+----------------+
| id              | int         | NO   | PRI | NULL    | auto_increment |
| department_name | varchar(50) | NO   |     | NULL    |                |
+-----------------+-------------+------+-----+---------+----------------+
2 rows in set (0.00 sec)

mysql> DESCRIBE project;
+--------------+--------------+------+-----+---------+----------------+
| Field        | Type         | Null | Key | Default | Extra          |
+--------------+--------------+------+-----+---------+----------------+
| id           | int          | NO   | PRI | NULL    | auto_increment |
| project_name | varchar(100) | NO   |     | NULL    |                |
| employee_id  | int          | YES  | MUL | NULL    |                |
+--------------+--------------+------+-----+---------+----------------+
3 rows in set (0.00 sec)

mysql> SELECT * FROM employee;
+----+--------+-----+--------------------------+--------+---------------+
| id | name   | age | job                      | sal    | department_id |
+----+--------+-----+--------------------------+--------+---------------+
|  1 | 松田   |  65 | 社長                     | 950000 |             1 |
|  2 | 山田   |  43 | 部長                     | 680000 |             2 |
|  3 | 北條   |  30 | 営業マネージャー         | 600000 |             3 |
|  4 | 佐藤   |  28 | エンジニア               | 500000 |             2 |
|  5 | 鈴木   |  35 | エンジニア               | 550000 |             2 |
+----+--------+-----+--------------------------+--------+---------------+
5 rows in set (0.00 sec)

mysql> SELECT * FROM department;
+----+-----------------+
| id | department_name |
+----+-----------------+
|  1 | 経営管理部      |
|  2 | 技術部          |
|  3 | 営業部          |
+----+-----------------+
3 rows in set (0.00 sec)

mysql> SELECT * FROM project;
+----+-----------------------------------------+-------------+
| id | project_name                            | employee_id |
+----+-----------------------------------------+-------------+
|  1 | 新規開発プロジェクト                    |           4 |
|  2 | マーケティングキャンペーン              |           3 |
|  3 | 製品改善プロジェクト                    |           5 |
+----+-----------------------------------------+-------------+
3 rows in set (0.01 sec)
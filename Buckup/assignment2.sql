-- HAVING: グループ条件
mysql> SELECT job, COUNT(*) FROM employee GROUP BY job HAVING COUNT(*) > 1;
-- +-----------------+----------+
-- | job             | COUNT(*) |
-- +-----------------+----------+
-- | エンジニア      |        2 |
-- +-----------------+----------+
-- 1 row in set (0.00 sec)

-- INNER JOIN: テーブルの結合
mysql> SELECT employee.name, department.department_name FROM employee INNER JOIN department ON employee.department_id = department.id;
-- +--------+-----------------+
-- | name   | department_name |
-- +--------+-----------------+
-- | 松田   | 経営管理部      |
-- | 山田   | 技術部          |
-- | 佐藤   | 技術部          |
-- | 鈴木   | 技術部          |
-- +--------+-----------------+
-- 4 rows in set (0.01 sec)

-- LEFT JOIN: 左結合
mysql> SELECT employee.name, department.department_name FROM employee LEFT JOIN department ON employee.department_id = department.id;
-- +--------+-----------------+
-- | name   | department_name |
-- +--------+-----------------+
-- | 松田   | 経営管理部      |
-- | 山田   | 技術部          |
-- | 佐藤   | 技術部          |
-- | 鈴木   | 技術部          |
-- | 佐藤   | NULL            |
-- +--------+-----------------+
-- 5 rows in set (0.00 sec)

-- サブクエリ: 条件の入れ子
mysql> SELECT * FROM employee WHERE sal > (SELECT AVG(sal) FROM employee);
-- +----+--------+-----+--------+---------+---------------+
-- | id | name   | age | job    | sal     | department_id |
-- +----+--------+-----+--------+---------+---------------+
-- |  1 | 松田   |  65 | 社長   | 1000000 |             1 |
-- |  2 | 山田   |  43 | 部長   |  680000 |             2 |
-- +----+--------+-----+--------+---------+---------------+
-- 2 rows in set (0.05 sec)

-- ORDER BYとLIMITの組み合わせ
mysql> SELECT * FROM employee ORDER BY sal DESC LIMIT 3;
-- +----+--------+-----+-----------------+---------+---------------+
-- | id | name   | age | job             | sal     | department_id |
-- +----+--------+-----+-----------------+---------+---------------+
-- |  1 | 松田   |  65 | 社長            | 1000000 |             1 |
-- |  2 | 山田   |  43 | 部長            |  680000 |             2 |
-- |  5 | 鈴木   |  35 | エンジニア      |  550000 |             2 |
-- +----+--------+-----+-----------------+---------+---------------+
-- 3 rows in set (0.01 sec)

-- ウィンドウ関数: 行番号の付与
mysql> SELECT name, sal, RANK() OVER (ORDER BY sal DESC) AS 'rank' FROM employee;
-- +--------+---------+------+
-- | name   | sal     | rank |
-- +--------+---------+------+
-- | 松田   | 1000000 |    1 |
-- | 山田   |  680000 |    2 |
-- | 鈴木   |  550000 |    3 |
-- | 佐藤   |  550000 |    3 |
-- | 佐藤   |  500000 |    5 |
-- +--------+---------+------+
-- 5 rows in set (0.00 sec)

-- トランザクション: データ操作
mysql> START TRANSACTION;
-- Query OK, 0 rows affected (0.00 sec)

mysql> UPDATE employee SET sal = sal - 50000 WHERE name = '山田';
-- Query OK, 1 row affected (0.03 sec)
-- Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE employee SET sal = sal + 50000 WHERE name = '鈴木';
-- Query OK, 1 row affected (0.01 sec)
-- Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM employee;
-- +----+--------+-----+-----------------+---------+---------------+
-- | id | name   | age | job             | sal     | department_id |
-- +----+--------+-----+-----------------+---------+---------------+
-- |  1 | 松田   |  65 | 社長            | 1000000 |             1 |
-- |  2 | 山田   |  43 | 部長            |  630000 |             2 |
-- |  4 | 佐藤   |  28 | エンジニア      |  500000 |             2 |
-- |  5 | 鈴木   |  35 | エンジニア      |  600000 |             2 |
-- |  6 | 佐藤   |  35 | 営業            |  550000 |          NULL |
-- +----+--------+-----+-----------------+---------+---------------+
-- 5 rows in set (0.01 sec)

-- CASE文: 条件による値の変更
mysql> SELECT sal, CASE WHEN sal >= 600000 THEN '高給' WHEN sal < 600000 THEN '普通' END FROM employee;
-- +---------+---------------------------------------------------------------------------+
-- | sal     | CASE WHEN sal >= 600000 THEN '高給' WHEN sal < 600000 THEN '普通' END     |
-- +---------+---------------------------------------------------------------------------+
-- | 1000000 | 高給                                                                      |
-- |  630000 | 高給                                                                      |
-- |  500000 | 普通                                                                      |
-- |  600000 | 高給                                                                      |
-- |  550000 | 普通                                                                      |
-- +---------+---------------------------------------------------------------------------+
-- 5 rows in set (0.00 sec)

-- 複雑なサブクエリ: 最大値の取得
mysql> SELECT * FROM employee WHERE (department_id, sal) IN (SELECT department_id, MAX(sal) FROM employee GROUP BY department_id);
-- +----+--------+-----+--------+---------+---------------+
-- | id | name   | age | job    | sal     | department_id |
-- +----+--------+-----+--------+---------+---------------+
-- |  1 | 松田   |  65 | 社長   | 1000000 |             1 |
-- |  2 | 山田   |  43 | 部長   |  630000 |             2 |
-- +----+--------+-----+--------+---------+---------------+
-- 2 rows in set (0.03 sec)

-- FULL OUTER JOIN: 全結合
mysql> SELECT * FROM employee LEFT JOIN department ON employee.department_id = department.id
    -> UNION
    -> SELECT * FROM employee RIGHT JOIN department ON employee.department_id = department.id;
-- +------+--------+------+-----------------+---------+---------------+------+-----------------+
-- | id   | name   | age  | job             | sal     | department_id | id   | department_name |
-- +------+--------+------+-----------------+---------+---------------+------+-----------------+
-- |    1 | 松田   |   65 | 社長            | 1000000 |             1 |    1 | 経営管理部      |
-- |    2 | 山田   |   43 | 部長            |  630000 |             2 |    2 | 技術部          |
-- |    4 | 佐藤   |   28 | エンジニア      |  500000 |             2 |    2 | 技術部          |
-- |    5 | 鈴木   |   35 | エンジニア      |  600000 |             2 |    2 | 技術部          |
-- |    6 | 佐藤   |   35 | 営業            |  550000 |          NULL | NULL | NULL            |
-- | NULL | NULL   | NULL | NULL            |    NULL |          NULL |    3 | 営業部          |
-- +------+--------+------+-----------------+---------+---------------+------+-----------------+
-- 6 rows in set (0.02 sec)
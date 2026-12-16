-- 全社員の情報を取得
mysql> SELECT * FROM employees;
-- +----+--------------+--------------------+--------+---------------------+---------------------+
-- | id | name         | position           | salary | created_at          | updated_at          |
-- +----+--------------+--------------------+--------+---------------------+---------------------+
-- |  1 | 山田太郎     | マネージャー       | 700000 | 2026-12-08 16:32:46 | 2026-12-08 16:32:46 |
-- |  2 | 佐藤花子     | エンジニア         | 500000 | 2026-12-08 16:32:46 | 2026-12-08 16:32:46 |
-- |  3 | 鈴木次郎     | エンジニア         | 500000 | 2026-12-08 16:32:46 | 2026-12-08 16:32:46 |
-- +----+--------------+--------------------+--------+---------------------+---------------------+
-- 3 rows in set (0.01 sec)

-- プロジェクトごとの割り当て時間の合計を取得
mysql> SELECT
    -> projects.name AS p,
    -> SUM(assignments.hours) AS a
    -> FROM
    -> projects
    -> LEFT JOIN
    -> assignments
    -> ON
    -> projects.id = assignments.project_id
    -> GROUP BY
    -> projects.id, projects.name;
-- +-----------------------------+------+
-- | p                           | a    |
-- +-----------------------------+------+
-- | 新製品開発                  |  250 |
-- | マーケティング戦略          |  200 |
-- +-----------------------------+------+
-- 2 rows in set (0.01 sec)

-- 社員ごとの担当プロジェクト名と作業時間を取得
mysql> SELECT
    -> employees.name AS e,
    -> projects.name AS p,
    -> assignments.hours AS a
    -> FROM
    -> employees
    -> LEFT JOIN
    -> assignments ON employees.id = assignments.employee_id
    -> LEFT JOIN
    -> projects ON assignments.project_id = projects.id;
-- +--------------+-----------------------------+------+
-- | e            | p                           | a    |
-- +--------------+-----------------------------+------+
-- | 山田太郎     | 新製品開発                  |  100 |
-- | 佐藤花子     | 新製品開発                  |  150 |
-- | 鈴木次郎     | マーケティング戦略          |  200 |
-- +--------------+-----------------------------+------+
-- 3 rows in set (0.02 sec)

-- 作業時間が100時間以上の割り当てを取得
mysql> SELECT assignments.id FROM assignments WHERE assignments.hours >= 100;
-- +----+
-- | id |
-- +----+
-- |  1 |
-- |  2 |
-- |  3 |
-- +----+
-- 3 rows in set (0.02 sec)

-- 各プロジェクトの予算に対する作業時間あたりのコストを計算して取得
mysql> SELECT
    -> projects.name AS p_name,
    -> projects.budget AS p_bud,
    -> SUM(assignments.hours) AS a_hou,
    -> projects.budget / SUM(assignments.hours) AS cost_per_hour
    -> FROM
    -> projects
    -> JOIN
    -> assignments ON projects.id = assignments.project_id
    -> GROUP BY
    -> projects.id,
    -> projects.name,
    -> projects.budget;
-- +-----------------------------+----------+-------+---------------+
-- | p_name                      | p_bud    | a_hou | cost_per_hour |
-- +-----------------------------+----------+-------+---------------+
-- | 新製品開発                  | 10000000 |   250 |    40000.0000 |
-- | マーケティング戦略          |  5000000 |   200 |    25000.0000 |
-- +-----------------------------+----------+-------+---------------+
-- 2 rows in set (0.03 sec)
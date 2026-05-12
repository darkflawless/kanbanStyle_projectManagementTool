-- Initialize schemas and users for single MySQL container
CREATE DATABASE IF NOT EXISTS auth_db;
CREATE DATABASE IF NOT EXISTS task_db;
CREATE DATABASE IF NOT EXISTS query_db;

CREATE USER IF NOT EXISTS 'auth_user'@'%' IDENTIFIED BY 'auth_pass';
CREATE USER IF NOT EXISTS 'task_user'@'%' IDENTIFIED BY 'task_pass';
CREATE USER IF NOT EXISTS 'query_user'@'%' IDENTIFIED BY 'query_pass';

GRANT ALL PRIVILEGES ON auth_db.* TO 'auth_user'@'%';
GRANT ALL PRIVILEGES ON task_db.* TO 'task_user'@'%';
GRANT ALL PRIVILEGES ON query_db.* TO 'query_user'@'%';

FLUSH PRIVILEGES;

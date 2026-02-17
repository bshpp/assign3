create database if not exists nets1038_w2026_bb_schema;
use nets1038_w2026_bb_schema;

create table if not exists users_bb (
	id int auto_increment primary key,
    username VARCHAR(60) NOT NULL UNIQUE,
    password_hash CHAR(32) NOT NULL,
    mobile VARCHAR(20) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT current_timestamp
);

create user if not exists 'nets1038_w2026_bb'@'localhost'
IDENTIFIED BY 'class123';

REVOKE ALL privileges, GRANT option from 'nets1038_w2026_bb'@'localhost';
GRANT SELECT, insert on nets1038_w2026_bb_schema.users_bb
TO 'nets1038_w2026_bb'@'localhost';

FLUSH PRIVILEGES;
SHOW GRANTS FOR 'nets1038_w2026_bb'@'localhost';

REVOKE INSERT On nets1038_w2026_bb_schema.users_bb
FROM 'nets1038_w2026_bb'@'localhost';
SHOW GRANTS FOR 'nets1038_w2026_bb'@'localhost';

GRANT INSERT 
ON nets1038_w2026_bb_schema.users_bb
TO 'nets1038_w2026_bb'@'localhost';
FLUSH PRIVILEGES;
SHOW GRANTS FOR 'nets1038_w2026_bb'@'localhost';

SELECT * FROM users_bb;
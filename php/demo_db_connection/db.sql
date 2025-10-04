CREATE DATABASE demo_db;
USE demo_db;
CREATE TABLE UserTbl(
	Username varchar(50),
    Password varchar(256),
    PRIMARY KEY (Username)
)
-- t2505epassword
INSERT INTO UserTbl(Username,Password) VALUES ('admin','$2a$12$1zGvGZqihsCs67W/E4jvGezLrVv/GguPDycoOwobG9CLn/LwlH0aO');
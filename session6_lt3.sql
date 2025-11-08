DROP SCHEMA IF EXISTS lt3 CASCADE;
CREATE SCHEMA lt3;
SET search_path TO lt3;
CREATE TABLE Customer (
                          id SERIAL PRIMARY KEY,
                          name VARCHAR(100),
                          email VARCHAR(100),
                          phone VARCHAR(20),
                          points INT
);

INSERT INTO Customer (name, email, phone, points)
VALUES
    ('Nguyễn Văn An', 'an.nguyen@email.com', '0912345678', 150),
    ('Trần Thị Bình', 'binh.tran@email.com', '0987654321', 50),
    ('Lê Hoàng Cường', 'cuong.le@email.com', '0905123456', 200),
    ('Phạm Thu Thủy', 'thuy.pham@email.com', '0977888999', 80),
    ('Vũ Đức Toàn', 'toan.vu@email.com', '0934567890', 120),
    ('Hoàng Thị Mai', NULL, '0944111222', 30),
    ('Đặng Văn Long', 'long.dang@email.com', '0922333444', 250);

SELECT DISTINCT c.id, c.name, c.email, c.phone, c.points FROM Customer c;

SELECT c.id, c.name, c.email, c.phone, c.points FROM Customer c
WHERE c.email IS NULL
;
SELECT c.id, c.name, c.email, c.phone, c.points FROM Customer c
ORDER BY c.points DESC
LIMIT 3 OFFSET 1;

SELECT c.id, c.name, c.email, c.phone, c.points FROM Customer c
ORDER BY c.name DESC;
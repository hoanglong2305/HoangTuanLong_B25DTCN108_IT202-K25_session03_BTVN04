CREATE DATABASE market_management;
USE market_management;

SET SQL_SAFE_UPDATES = 0;
SET SQL_SAFE_UPDATES = 1;

CREATE TABLE ORDERS (
OrderID INT PRIMARY KEY AUTO_INCREMENT,
CustomerName VARCHAR(100),
OrderDate DATETIME,
TotalAmount DECIMAL(18, 2),
Status VARCHAR(20),
IsDeleted BIT DEFAULT 0

);

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyên Văn A', '2023-01-10', 500000, 'Completed' ),
('Khách hàng vang lai', '2023-02-15', 1200000, 'Canceled' ),
('Trần Thị B', '2023-05-20', 300000, 'Canceled' ),
('Lê Văn C', '2024-01-05', 850000, 'Completed' );

SELECT * FROM ORDERS WHERE Status = 'Completed';

UPDATE ORDERS
SET isDeleted = 1
WHERE Status = 'Canceled';

SELECT * FROM ORDERS WHERE isDeleted = 0;

SELECT * FROM ORDERS WHERE Status = 'Canceled';
CREATE DATABASE SalesManagement;
USE SalesManagement;


CREATE TABLE Product(
product_id  INT AUTO_INCREMENT  PRIMARY KEY ,
product_name VARCHAR(255) NOT NULL,
manufacturer VARCHAR(255) ,
price DECIMAL(10,2),
stock_quantity INT 
);

CREATE TABLE  Customer(
customer_id INT AUTO_INCREMENT  PRIMARY KEY ,
full_name VARCHAR(255) NOT NULL,
email VARCHAR(255),
phone VARCHAR(20),
address TEXT
);

CREATE TABLE `Order`(
order_id INT AUTO_INCREMENT  PRIMARY KEY,
oder_date DATE,
total_amount DECIMAL(10,2),
customer_id INT ,
CONSTRAINT FOREIGN KEY (customer_id)  REFERENCES  Customer (customer_id)
);

CREATE TABLE  Order_detail(
order_id INT PRIMARY KEY  ,
product_id INT PRIMARY KEY , 
quantity int,
price_at_time DECIMAL(10.2),
FOREIGN KEY (order_id) REFERENCES `Order`(order_id),
FOREIGN KEY (product_id) REFERENCES Product (product_id)
);

ALTER TABLE `Order`
ADD note TEXT;

ALTER TABLE Product 
CHANGE manufacturer nha_san_xuat VARCHAR(255);

DROP TABLE `Order`;
DROP TABLE Order_detail;


INSERT INTO Product (product_name, nha_san_xuat, price , stock_quantity)
VALUES
('Macbook Air M2', 'Apple', 20000000, 10 ),
('Iphone 14', 'Apple', 18000000, 15 ),
('Galaxy S23', 'Samsung ', 15000000, 20 ),
('Dell XPS 13', 'Dell', 22000000, 5 ),
('Asus TUF ', 'Asus', 20000000, 8 );

INSERT INTO Customer (full_name, email, phone  , address)
VALUES
('Nguyễn Văn A', 'a@gmail.com', '0123456789', 'HaNoi ' ),
('Trần Thị B ', 'b@gmail.com', '0987654321', 'HCM' ),
('Lê Văn C', 'c@gmail.com ', NULL, 'DaNang'),
('Phạm Thị D', 'd@gmail.com', '0111111111', 'HaNoi ' ),
('Hoàng Văn E ', 'e@gmail.com', 20000000, 'HCM'  );

INSERT INTO `Order` ( order_date, total_amount, customer_id)
VALUES
('2026-3-10', 20000000, 1),  
('2026-3-15', 15000000, 2),  
('2026-2-20', 18000000, 1),  
('2026-3-25', 22000000, 3),  
('2026-1-10', 17000000, 4);

INSERT INTO  Order_detail ( order_id, product_id, quantity , price_at_time)
VALUE 
(1,1,1,20000000),
(2,3,1,15000000),
(3,2,1,18000000),
(4,4,1,22000000),
(5,5,1,17000000);
 
 UPDATE Product 
 SET price = price * 0.1
WHERE nha_san_xuat = 'Apple';

 DELETE FROM Customer 
 WHERE phone IS NULL;
 
 SELECT * FROM  Product 
 WHERE price BETWEEN  10000000 AND 20000000;
 
 
 SELECT p.product_name 
 FROM  Product p
 WHERE  product_id = 1;
 
  SELECT p.product_name 
 FROM  Product p
 WHERE  product_id = 1;
 
 SELECT c.*
 FROM Customer c
 WHERE 
 
 
 
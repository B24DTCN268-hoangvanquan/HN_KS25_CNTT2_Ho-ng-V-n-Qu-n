CREATE database ShopManager;
USE ShopManager;

CREATE table Categorries (
	category_id INT PRIMARY KEY,
    category_name varchar(50) NOT NULL
);

CREATE table Products (
	product_id int primary key,
    product_name varchar(100) not null,
    price decimal(10,2),
    stock int not null,
    category_id int,
    foreign key (category_id) references Categorries(category_id)
    
);

INSERT INTO Products (product_id,product_name, price, stock)
VALUE 
('iPhone 15', 25000000, 10, 1),
('Samsung S23', 20000000, 5, 1),
('Áo sơ mi nam', 500000, 50, 2),
('Giày thể thao', 1200000, 20, 2);

UPDATE Products
SET price = 26000000
WHERE product_name = 'iPhone 15';

DELETE FROM Products
WHERE product_id = 4;
DELETE FROM Products
WHERE price < 1000000;


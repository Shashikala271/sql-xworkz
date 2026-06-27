create database instagram_db;

use instagram_db;

create table user_info(
user_id int primary key,
user_name varchar(23) not null unique,
phone_number bigint check(length(phone_number)=10),
dateOfBirth date,
nationality varchar(23) default 'Indian');

desc user_info;

select * from  user_info;
insert into user_info(user_id, user_name, phone_number, dateOfBirth) values (1,"Ram",1234567898,"2003-09-01");

insert into user_info(user_id, user_name, phone_number, dateOfBirth) values (2,"Rahul_09",1234567898,"2003-09-04");

create table post_info(

post_id int primary key,
no_Of_likes int,
caption varchar(30),
user_id int,
foreign key (user_id) references user_info(user_id));


select * from post_info;

insert into post_info values(1,34,"Break time",1);

insert into post_info  (post_id, no_Of_likes, caption, user_id) values(11,56,"helloo",2);

desc post_info;

update post_info set user_id=34 where post_id=11;

delete from user_info;



set autocommit=0;

insert into post_info  (post_id, no_Of_likes, caption, user_id) values(2,16,"helloo hi ",2);

update user_info set dateOfBirth="23-09-12" where user_id=2;

select * from user_info;

rollback;

insert into post_info  (post_id, no_Of_likes, caption, user_id) values(2,16,"helloo hi ",2);

update user_info set dateOfBirth="23-09-12" where user_id=2;

commit;

select  user_id, user_name  from user_info;

select  user_id, user_name as name from user_info;

select  user_id, user_name  name from user_info;

select  user_id, user_name  name , phone_number mobile_number from user_info;

use flowermarket_db

create TABLE flowers(
    flower_id INT ,
    flower_name VARCHAR(100) ,
    category VARCHAR(50),
    color VARCHAR(30),
    price DECIMAL(10,2),
    stock INT
);

INSERT INTO flowers (flower_id, flower_name, category, color, price, stock) VALUES
(1, 'Rose', 'Bouquet', 'Red', 250.00, 50),
(2, 'Lily', 'Loose Flower', 'White', 180.00, 30),
(3, 'Jasmine', 'Garland', 'White', 120.00, 100),
(4, 'Sunflower', 'Decorative', 'Yellow', 200.00, 40);

desc flowers;

select * from flowers;


CREATE TABLE customers (
    customer_id INT ,
    customer_name VARCHAR(100) ,
    phone VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(255)
);

INSERT INTO customers (customer_id, customer_name, phone, email, address) VALUES
(1, 'Naveen', '9876543210', 'naveen@gmail.com', 'Bangalore'),
(2, 'Rahul', '9876543211', 'rahul@gmail.com', 'Mysore'),
(3, 'Priya', '9876543212', 'priya@gmail.com', 'Hubli'),
(4, 'Anjali', '9876543213', 'anjali@gmail.com', 'Mangalore');


desc customers;

select * from customers;


CREATE TABLE suppliers (
    supplier_id INT ,
    supplier_name VARCHAR(100),
    phone VARCHAR(15),
    city VARCHAR(50),
    email VARCHAR(100)
);

INSERT INTO suppliers (supplier_id, supplier_name, phone, city, email) VALUES
(1, 'Green Garden', '9123456789', 'Bangalore', 'green@gmail.com'),
(2, 'Fresh Flowers', '9234567890', 'Mysore', 'fresh@gmail.com'),
(3, 'Nature Bloom', '9345678901', 'Hubli', 'nature@gmail.com'),
(4, 'Flower World', '9456789012', 'Mangalore', 'world@gmail.com');

desc suppliers;

select * from suppliers;


CREATE TABLE orders (
    order_id INT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    status VARCHAR(30)
);

INSERT INTO orders (order_id, customer_id, order_date, total_amount, status) VALUES
(1, 1, '2026-06-20', 500.00, 'Pending'),
(2, 2, '2026-06-21', 750.00, 'Delivered'),
(3, 3, '2026-06-22', 300.00, 'Processing'),
(4, 4, '2026-06-23', 900.00, 'Pending');

desc orders;

select * from orders;

CREATE TABLE order_details (
    order_detail_id INT ,
    order_id INT,
    flower_id INT,
    quantity INT,
    price DECIMAL(10,2)
);

INSERT INTO order_details (order_detail_id, order_id, flower_id, quantity, price) VALUES
(1, 1, 1, 2, 500.00),
(2, 2, 2, 3, 540.00),
(3, 3, 3, 5, 600.00),
(4, 4, 4, 4, 800.00);

desc order_details;

select * from order_details;

UPDATE flowers
SET price = 300.00,
    stock = 80
WHERE flower_id = 1;

UPDATE customers
SET phone = '9876543210'
WHERE customer_id = 2;

UPDATE suppliers
SET city = 'Mysore'
WHERE supplier_id = 3;

UPDATE orders
SET status = 'Delivered',
    total_amount = 1500.00
WHERE order_id = 4;



SET autocommit = 0;

INSERT INTO flowers (flower_id, flower_name, category, color, price, stock) VALUES (1, 'Rose', 'Bouquet', 'Red', 250.00, 50);

UPDATE customers SET phone = '9876543210' WHERE customer_id = 2;

SELECT * FROM customers;

ROLLBACK;



SET autocommit = 0;

INSERT INTO flowers (flower_id, flower_name, category, color, price, stock) VALUES (1, 'Rose', 'Bouquet', 'Red', 250.00, 50);

UPDATE customers SET phone = '9876543210' WHERE customer_id = 2;

COMMIT;

DELETE FROM flowers
WHERE flower_id = 1;

DELETE FROM suppliers
WHERE supplier_id = 3;

DELETE FROM orders
WHERE order_id = 3;



DELETE FROM customers
WHERE customers_id = 3;

DELETE FROM customers
WHERE order_id = 3;

SELECT * FROM customers;



USE restaurant_db;


CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(200) NOT NULL,
    city VARCHAR(50),
    gender VARCHAR(10) CHECK (gender IN ('Male','Female','Other')),
    registration_date DATE DEFAULT (CURRENT_DATE)
);


INSERT INTO customers (customer_name, phone, email, address, city, gender) VALUES
('Rahul', '9876500001', 'rahul@gmail.com', 'MG Road', 'Bangalore', 'Male'),
('Priya', '9876500002', 'priya@gmail.com', 'BTM Layout', 'Bangalore', 'Female'),
('Arun', '9876500003', 'arun@gmail.com', 'JP Nagar', 'Mysore', 'Male'),
('Sneha', '9876500004', 'sneha@gmail.com', 'Vijayanagar', 'Hubli', 'Female'),
('Kiran', '9876500005', 'kiran@gmail.com', 'RR Nagar', 'Mangalore', 'Male'),
('Anjali', '9876500006', 'anjali@gmail.com', 'Whitefield', 'Bangalore', 'Female'),
('Rohit', '9876500007', 'rohit@gmail.com', 'Electronic City', 'Bangalore', 'Male'),
('Pooja', '9876500008', 'pooja@gmail.com', 'Rajajinagar', 'Tumkur', 'Female'),
('Vikas', '9876500009', 'vikas@gmail.com', 'Indiranagar', 'Bangalore', 'Male'),
('Meena', '9876500010', 'meena@gmail.com', 'HSR Layout', 'Bangalore', 'Female');


CREATE TABLE menu (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    item_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) CHECK (price > 0),
    availability VARCHAR(20) DEFAULT 'Available',
    quantity INT DEFAULT 0 CHECK (quantity >= 0),
    rating DECIMAL(2,1) CHECK (rating BETWEEN 1 AND 5),
    description VARCHAR(200)
);


INSERT INTO menu (item_name, category, price, availability, quantity, rating, description) VALUES
('Veg Biryani', 'Main Course', 180, 'Available', 50, 4.5, 'Spicy rice'),
('Chicken Biryani', 'Main Course', 250, 'Available', 40, 4.8, 'Chicken rice'),
('Masala Dosa', 'Breakfast', 80, 'Available', 60, 4.6, 'Crispy dosa'),
('Idli', 'Breakfast', 50, 'Available', 100, 4.2, 'Soft idli'),
('Paneer Butter Masala', 'Curry', 220, 'Available', 30, 4.7, 'Paneer curry'),
('Noodles', 'Chinese', 150, 'Available', 35, 4.3, 'Veg noodles'),
('Fried Rice', 'Chinese', 160, 'Available', 25, 4.4, 'Veg fried rice'),
('Pizza', 'Fast Food', 300, 'Available', 20, 4.9, 'Cheese pizza'),
('Burger', 'Fast Food', 120, 'Available', 45, 4.1, 'Veg burger'),
('Ice Cream', 'Dessert', 90, 'Available', 70, 4.5, 'Vanilla ice cream');




CREATE TABLE staff (
    staff_id INT PRIMARY KEY AUTO_INCREMENT,
    staff_name VARCHAR(100) NOT NULL,
    designation VARCHAR(50) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10,2) CHECK (salary > 0),
    shift VARCHAR(20) DEFAULT 'Morning',
    joining_date DATE NOT NULL
);

INSERT INTO staff (staff_name, designation, phone, email, salary, shift, joining_date) VALUES
('Ramesh', 'Manager', '9000000001', 'ramesh@gmail.com', 50000, 'Morning', '2023-01-10'),
('Suresh', 'Chef', '9000000002', 'suresh@gmail.com', 40000, 'Morning', '2023-02-15'),
('Mahesh', 'Waiter', '9000000003', 'mahesh@gmail.com', 22000, 'Evening', '2023-03-20'),
('Geetha', 'Cashier', '9000000004', 'geetha@gmail.com', 25000, 'Morning', '2023-04-05'),
('Divya', 'Waiter', '9000000005', 'divya@gmail.com', 22000, 'Evening', '2023-05-12'),
('Ajay', 'Chef', '9000000006', 'ajay@gmail.com', 42000, 'Morning', '2023-06-18'),
('Nisha', 'Cleaner', '9000000007', 'nisha@gmail.com', 18000, 'Night', '2023-07-01'),
('Manoj', 'Security', '9000000008', 'manoj@gmail.com', 20000, 'Night', '2023-08-14'),
('Keerthi', 'Receptionist', '9000000009', 'keerthi@gmail.com', 24000, 'Morning', '2023-09-11'),
('Vijay', 'Helper', '9000000010', 'vijay@gmail.com', 17000, 'Evening', '2023-10-21');


CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10,2) CHECK (total_amount > 0),
    payment_mode VARCHAR(30),
    status VARCHAR(20) DEFAULT 'Pending',
    table_number INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


INSERT INTO orders (customer_id, order_date, total_amount, payment_mode, status, table_number) VALUES
(1, '2026-06-01', 350, 'Cash', 'Completed', 1),
(2, '2026-06-02', 500, 'UPI', 'Completed', 2),
(3, '2026-06-03', 250, 'Card', 'Pending', 3),
(4, '2026-06-04', 700, 'Cash', 'Completed', 4),
(5, '2026-06-05', 420, 'UPI', 'Preparing', 5),
(6, '2026-06-06', 900, 'Card', 'Completed', 6),
(7, '2026-06-07', 300, 'Cash', 'Pending', 7),
(8, '2026-06-08', 550, 'UPI', 'Completed', 8),
(9, '2026-06-09', 800, 'Card', 'Preparing', 9),
(10, '2026-06-10', 600, 'Cash', 'Completed', 10);





CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT CHECK (quantity > 0),
    price DECIMAL(10,2) CHECK (price > 0),
    discount DECIMAL(5,2) DEFAULT 0,
    subtotal DECIMAL(10,2),
    remarks VARCHAR(100),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (item_id) REFERENCES menu(item_id)
);





INSERT INTO order_details (order_id, item_id, quantity, price, discount, subtotal, remarks) VALUES
(1, 1, 2, 180, 10, 350, 'Less spicy'),
(2, 2, 2, 250, 0, 500, 'Extra chicken'),
(3, 3, 3, 80, 0, 240, 'Crispy'),
(4, 5, 2, 220, 20, 420, 'Medium spicy'),
(5, 6, 2, 150, 0, 300, 'No onion'),
(6, 8, 3, 300, 50, 850, 'Extra cheese'),
(7, 9, 2, 120, 0, 240, 'Normal'),
(8, 10, 4, 90, 0, 360, 'Chocolate syrup'),
(9, 4, 5, 50, 10, 240, 'Hot'),
(10, 7, 3, 160, 20, 460, 'Extra sauce');


SELECT item_name, price
FROM menu
WHERE price > 150;


SELECT *
FROM orders
WHERE status = 'Completed';


SELECT staff_name, designation, salary
FROM staff
ORDER BY salary DESC;

SELECT staff_name, designation, salary
FROM staff
ORDER BY salary ASC;


SELECT c.customer_name, o.order_id, o.total_amount
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;


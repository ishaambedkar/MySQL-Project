-- creating database

create database food_delivery_analytics;
use food_delivery_analytics;

-- verification of database
select database();


-- Creating tables

-- table 1 CUSTOMERS

create table customers(
customer_id int primary key auto_increment,
customer_name varchar(100) not null,
phone varchar(15) not null unique,
email varchar(120) unique,
city varchar(50) not null,
signup_date date not null);

-- table 2 RESTAURATNS

create table restaurants(
restaurant_id int primary key auto_increment,
restaurant_name varchar(120) not null,
cuisine_type varchar(60) not null,
city varchar(50) not null,
opening_date date ,
is_active tinyint  not null default 1);

-- show a warning for creating this table
-- integer display width is deprecated and will be removed in a future release.
show tables;

-- table 3 MENU ITEMS

create table menu_items(
item_id int primary key auto_increment,
restaurant_id int not null,
item_name varchar(100) not null,
category varchar(50),
price decimal(10,2) not null,
is_available tinyint not null default 1,
constraint fk_menu_restaurant
foreign key (restaurant_id)
references restaurants(restaurant_id),
constraint chk_item_price check (price>=0));



-- table 4  DELIVERY PARTNERS
create table delivery_partners (
partner_id int primary key auto_increment,
partner_name varchar(100) not null ,
phone varchar(15) not null unique,
vehicle_type varchar(30),
joining_date date,
partner_city varchar(50));



-- table 5  ORDERS
create table orders(
order_id int primary key auto_increment,
customer_id int not null ,
restaurant_id int not null,
order_datetime datetime not null,
order_status varchar(20) not null,
total_amount decimal(10,2) not null,
delivery_address varchar(200) not null,
constraint fk_orders_customer
foreign key (customer_id) references customers(customer_id),
constraint fk_order_restaurant
foreign key (restaurant_id) references restaurants(restaurant_id),
constraint chk_order_amount check (total_amount >=0),
constraint chk_order_status check
(order_status in ('Placed' , 'Preparing' , 'Out for Delivery' , 'Delivery' , 'Cancelled'))
);


-- table 6  ORDER ITEMS
create table order_items (
order_items_id int primary key auto_increment ,
  order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_orderitems_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_orderitems_item
        FOREIGN KEY (item_id) REFERENCES menu_items(item_id),
    CONSTRAINT chk_quantity CHECK (quantity > 0),
    CONSTRAINT chk_unit_price CHECK (unit_price >= 0)
    );
    
    -- table 7   DELIVERIES
   CREATE TABLE deliveries (
    delivery_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL UNIQUE,
    partner_id INT,
    pickup_time DATETIME,
    delivered_time DATETIME,
    delivery_status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_delivery_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_delivery_partner
        FOREIGN KEY (partner_id) REFERENCES delivery_partners(partner_id),
    CONSTRAINT chk_delivery_status CHECK
        (delivery_status IN ('Assigned','Picked Up','Delivered','Failed'))
        );
        
        
        -- table 8   PAYMENTS
        CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL UNIQUE,
    payment_date DATETIME,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,
    amount_paid DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_payment_order
	FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT chk_payment_amount CHECK (amount_paid >= 0),
    CONSTRAINT chk_payment_status CHECK
        (payment_status IN ('Paid','Pending','Failed','Refunded'))
        );
        
        
	-- table 9  RATINGS
        
CREATE TABLE ratings (
rating_id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT NOT NULL UNIQUE,
customer_id INT NOT NULL,
restaurant_id INT NOT NULL,
rating TINYINT NOT NULL,
review_text VARCHAR(300),
rating_date DATE NOT NULL,
CONSTRAINT fk_rating_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
CONSTRAINT fk_rating_customer FOREIGN KEY (customer_id) 
REFERENCES customers(customer_id),
CONSTRAINT fk_rating_restaurant FOREIGN KEY (restaurant_id) 
REFERENCES restaurants(restaurant_id),
CONSTRAINT chk_rating_value CHECK (rating BETWEEN 1 AND 5)
);


--  ALL TABLES VERIFY

SHOW TABLES;

describe ORDERS;

describe order_items;

-- INSERT SAMPLE DATA 

-- INSERT RECORDS IN CUSTOMERS TABLE

insert INTO CUSTOMERS(
customer_name, phone, email, city, signup_date) VALUES
('Aarav Sharma','9876500001','aarav@example.com','Dehradun','2025-01-05'),
('Meera Verma','9876500002','meera@example.com','Delhi','2025-01-12'),
('Kabir Singh','9876500003','kabir@example.com','Dehradun','2025-02-01'),
('Ananya Gupta','9876500004','ananya@example.com','Jaipur','2025-02-15'),
('Rohan Das','9876500005','rohan@example.com','Delhi','2025-03-02'),
('Ishita Rao','9876500006','ishita@example.com','Dehradun','2025-03-10');


-- INSERT RECORDS IN RESTARUNTS TABLE

INSERT INTO RESTAURANTS
(restaurant_name, cuisine_type, city, opening_date, is_active) VALUES
('Himalayan Bites','North Indian','Dehradun','2020-04-10',1),
('Spice Route Kitchen','Chinese','Delhi','2019-08-20',1),
('Green Bowl Cafe','Healthy Food','Dehradun','2022-01-15',1),
('Royal Thali House','North Indian','Jaipur','2018-06-01',1);



-- INSERT RECORDS IN MENU ITEMSM TABLE

INSERT INTO MENU_ITEMS
(restaurant_id, item_name, category, price, is_available) VALUES
(1,'Paneer Butter Masala','Main Course',260.00,1),
(1,'Butter Naan','Bread',40.00,1),
(1,'Veg Biryani','Main Course',190.00,1),
(2,'Hakka Noodles','Main Course',180.00,1),
(2,'Manchurian','Starter',160.00,1),
(2,'Spring Rolls','Starter',120.00,1),
(3,'Quinoa Salad','Healthy Bowl',220.00,1),
(3,'Fruit Smoothie','Beverage',130.00,1),
(4,'Special Veg Thali','Combo Meal',240.00,1),
(4,'Gulab Jamun','Dessert',70.00,1);


-- INSERT RECORDS IN DELIVERY PARTNERS TABLE

INSERT INTO DELIVERY_PARTNERS
(partner_name, phone, vehicle_type, joining_date, partner_city) VALUES
('Vikas Rawat','9811100001','Bike','2024-05-01','Dehradun'),
('Neha Khan','9811100002','Scooter','2024-07-15','Delhi'),
('Arjun Yadav','9811100003','Bike','2025-01-10','Jaipur'),
('Simran Kaur','9811100004','Bike','2025-02-20','Dehradun');


-- INSERT RECORDS  IN ORDERS TABLE
INSERT INTO ORDERS
(customer_id, restaurant_id, order_datetime, order_status, total_amount, delivery_address) VALUES
(1,1,'2025-04-01 12:15:00','Delivered',340.00,'Rajpur Road, Dehradun'),
(2,2,'2025-04-01 13:05:00','Delivered',340.00,'Lajpat Nagar, Delhi'),
(3,3,'2025-04-02 19:20:00','Delivered',350.00,'Ballupur, Dehradun'),
(4,4,'2025-04-03 20:10:00','Cancelled',310.00,'Vaishali Nagar, Jaipur'),
(1,1,'2025-04-04 14:30:00','Delivered',450.00,'Rajpur Road, Dehradun'),
(5,2,'2025-04-04 21:00:00','Out for Delivery',300.00,'Dwarka, Delhi'),
(6,3,'2025-04-05 10:45:00','Preparing',350.00,'Clement Town, Dehradun'),
(2,2,'2025-04-06 18:25:00','Delivered',300.00,'Lajpat Nagar, Delhi'),
(3,1,'2025-04-07 13:40:00','Delivered',380.00,'Ballupur, Dehradun'),
(5,4,'2025-04-08 19:15:00','Delivered',550.00,'Dwarka, Delhi');

ALTER TABLE ORDERS
DROP CHECK CHK_ORDER_STATUS;

ALTER TABLE ORDERS
ADD constraint  CHK_order_status check
(order_status in ('Placed' , 'Preparing' , 'Out for Delivery' , 'Delivered' , 'Cancelled'));

-- INSERT RECORDS IN ORDER ITEMS TABLE
INSERT INTO ORDER_ITEMS
 (order_id, item_id, quantity, unit_price) VALUES
(1,1,1,260.00),(1,2,2,40.00),
(2,4,1,180.00),(2,5,1,160.00),
(3,7,1,220.00),(3,8,1,130.00),
(4,9,1,240.00),(4,10,1,70.00),
(5,1,1,260.00),(5,3,1,190.00),
(6,4,1,180.00),(6,6,1,120.00),
(7,7,1,220.00),(7,8,1,130.00),
(8,4,1,180.00),(8,5,1,120.00),
(9,1,1,260.00),(9,2,3,40.00),
(10,9,2,240.00),(10,10,1,70.00);




-- INSERT RECORDS IN DELIVERIES TABLE

INSERT INTO DELIVERIES
(order_id, partner_id, pickup_time, delivered_time, delivery_status) VALUES
(1,1,'2025-04-01 12:35:00','2025-04-01 13:05:00','Delivered'),
(2,2,'2025-04-01 13:25:00','2025-04-01 14:00:00','Delivered'),
(3,4,'2025-04-02 19:45:00','2025-04-02 20:20:00','Delivered'),
(4,3,NULL,NULL,'Failed'),
(5,1,'2025-04-04 14:55:00','2025-04-04 15:30:00','Delivered'),
(6,2,'2025-04-04 21:25:00',NULL,'Picked Up'),
(7,4,NULL,NULL,'Assigned'),
(8,2,'2025-04-06 18:50:00','2025-04-06 19:25:00','Delivered'),
(9,1,'2025-04-07 14:00:00','2025-04-07 14:40:00','Delivered'),
(10,3,'2025-04-08 19:40:00','2025-04-08 20:20:00','Delivered');


-- INSERT REORDS IN PAYMENTS TABLE
INSERT INTO PAYMENTS
(order_id, payment_date, payment_method, payment_status, amount_paid) VALUES
(1,'2025-04-01 12:16:00','UPI','Paid',340.00),
(2,'2025-04-01 13:06:00','Card','Paid',340.00),
(3,'2025-04-02 19:21:00','UPI','Paid',350.00),
(4,'2025-04-03 20:11:00','Cash','Refunded',310.00),
(5,'2025-04-04 14:31:00','UPI','Paid',450.00),
(6,'2025-04-04 21:01:00','Card','Pending',0.00),
(7,'2025-04-05 10:46:00','UPI','Pending',0.00),
(8,'2025-04-06 18:26:00','Cash','Paid',300.00),
(9,'2025-04-07 13:41:00','UPI','Paid',380.00),
(10,'2025-04-08 19:16:00','Card','Paid',550.00);



-- INSERT RECORDS IN RATINGS TABLE
INSERT INTO RATINGS
(order_id, customer_id, restaurant_id, rating, review_text, rating_date) VALUES
(1,1,1,5,'Fresh food and quick delivery','2025-04-01'),
(2,2,2,4,'Good taste','2025-04-01'),
(3,3,3,5,'Healthy and delicious','2025-04-02'),
(5,1,1,4,'Good food, slightly late','2025-04-04'),
(8,2,2,3,'Average experience','2025-04-06'),
(9,3,1,5,'Excellent meal','2025-04-07'),
(10,5,4,4,'Good portion size','2025-04-08');


SHOW TABLES;

-- VERIFY INSERTED RECORDS

select COUNT(*) AS TOTAL_CUSTOMERS FROM CUSTOMERS;
select COUNT(*) AS TOTAL_RESTAIURANTS FROM RESTAURANTS;
select COUNT(*) AS TOTAL_ORDERS FROM ORDERS;
select COUNT(*) AS TOTAL_DELIVERIES FROM DELIVERIES;
select COUNT(*) AS TOTAL_PAYMENT FROM PAYMENTS;
select COUNT(*) AS TOTAL_RATING FROM RATINGS;
select COUNT(*) AS TOTAL_ORDER_ITEMS FROM ORDER_ITEMS;



-- BUSINESS ANALYTICS QUERIES
SHOW TABLES;

-- 1. TOTAL ORDER VALUES 
select *FROM ORDERS;

select SUM(TOTAL_AMOUNT) AS TOTAL_VALUE FROM ORDERS;

-- 2.  NUMBER OF ORDERS BY STATUS
select *FROM ORDERS;
select ORDER_STATUS , COUNT(*) AS TOTAL_ORDERS
FROM ORDERS
group by ORDER_STATUS
ORDER BY  TOTAL_ORDERS DESC;


-- 3. RESTAURANT-WISE ORDERS AND SALES

select *FROM RESTAURANTS;

select R.RESTAURANT_NAME ,
COUNT(O.ORDER_ID) AS TOTAL_ORDERS,
SUM(O.TOTAL_AMOUNT) AS TOTAL_SALES
FROM RESTAURANTS R 
LEFT JOIN ORDERS O 
ON R.RESTAURANT_ID=R.RESTAURANT_ID 
group by R.RESTAURANT_ID , R.RESTAURANT_NAME
ORDER BY TOTAL_SALES DESC;


select *FROM ORDER_ITEMS;
select *FROM MENU_ITEMS;
select *FROM ORDERS;

--  4. TOP-SELLING MENU ITEMS BY QUANTITY
select M.ITEM_NAME ,
SUM(OI.QUANTITY) AS TOP_SELLING_ITEMS
FROM MENU_ITEMS M
JOIN ORDER_ITEMS OI ON M.ITEM_ID = OI.ITEM_ID
JOIN ORDERS O ON OI.ORDER_ID=O.ORDER_ID
WHERE O.ORDER_STATUS <> 'CANCELLED'
GROUP BY M.ITEM_ID, M.ITEM_NAME
order by TOP_SELLING_ITEMS DESC;



-- 5. REVENUE BY CUISINE TYPE

select *FROM RESTAURANTS;


select R.CUISINE_TYPE ,
SUM(O.TOTAL_AMOUNT) AS TOTAL_REVENUE 
FROM RESTAURANTS R
JOIN ORDERS O ON R.RESTAURANT_ID=O.RESTAURANT_ID
where O.ORDER_STATUS <> 'CANCELLED'
group by R.CUISINE_TYPE
ORDER BY TOTAL_REVENUE DESC;

-- 6. AVERAGE ORDER value
select AVG(TOTAL_AMOUNT) AS AVG_ORDER FROM ORDERS;
select *FROM ORDERS;
select AVG(TOTAL_AMOUNT) AS DELIVERED_ORDER_AVG FROM ORDERS
WHERE ORDER_STATUS= 'DELIVERED';


-- 7. Customers with more than one order
select *FROM CUSTOMERS;
select  C.CUSTOMER_ID,C.CUSTOMER_NAME ,
COUNT(O.ORDER_ID) AS ORDER_COUNT
FROM CUSTOMERS C 
INNER JOIN ORDERS O ON C.CUSTOMER_ID=O.CUSTOMER_ID
group by C.CUSTOMER_ID , C.CUSTOMER_NAME
HAVING COUNT(O.ORDER_ID)>1
order by ORDER_COUNT DESC;

-- 8. PENDING OR UNPAID PAYMENTS
select *FROM PAYMENTS;
select*FROM CUSTOMERS;
select *FROM ORDERS;

select O.ORDER_ID , C.CUSTOMER_NAME ,
P.PAYMENT_METHOD, P.PAYMENT_STATUS,
P.AMOUNT_PAID, O.TOTAL_AMOUNT
FROM ORDERS O
INNER JOIN CUSTOMERS C ON O.CUSTOMER_ID = C.CUSTOMER_ID
INNER JOIN PAYMENTS P ON O.ORDER_ID = P.ORDER_ID
WHERE P.PAYMENT_STATUS = 'pENDING';


-- 9. AVERAGE RESTAURANT RATING

select R.RESTAURANT_NAME ,
ROUND(AVG(RT.RATING),2) AS AVERAGE_RATING,
COUNT(RT.RATING_ID) AS NUMBER_OF_REVIEWS
FROM RESTAURANTS R 
LEFT JOIN RATINGS RT ON R.RESTAURANT_ID =RT.RESTAURANT_ID
group by R.RESTAURANT_ID , R.RESTAURANT_NAME
ORDER BY AVERAGE_RATING;


-- 10. DELIVERY TIME IN MINUTES

select *FROM DELIVERIES;
select *FROM DELIVERY_PARTNERS;

select D.DELIVERY_ID , D.ORDER_ID,
DP.PARTNER_NAME,
timestampdiff(MINUTE , D.PICKUP_TIME , D.DELIVERED_TIME)
AS DELIVERY_MINUTES
FROM DELIVERIES D
LEFT JOIN DELIVERY_PARTNERS DP ON DP.PARTNER_ID = D.PARTNER_ID
WHERE D.PICKUP_TIME IS NOT  NULL
AND D.DELIVERED_TIME IS NOT NULL
ORDER BY DELIVERY_MINUTES;

-- 11. AVERAGE DELIVERY TIME BY PARTNER
select DP.PARTNER_NAME,
round(AVG(TIMESTAMPDIFF(MINUTE , D.PICKUP_TIME,D.DELIVERED_TIME)),2) AS AVG_DELIVERY_MINUTES,
COUNT(D.DELIVERY_ID) AS COMPLETED_DELIVERIES
FROM DELIVERY_PARTNERS DP
JOIN DELIVERIES D ON DP.PARTNER_ID = D.PARTNER_ID
WHERE D.DELIVERY_STATUS= 'DELIVERED'
AND D.PICKUP_TIME IS NOT NULL
AND D.DELIVERED_TIME IS NOT NULL
group by DP.PARTNER_ID , DP.PARTNER_NAME
ORDER BY AVG_DELIVERY_MINUTES;


-- 12. PAYMENT COLLECTION BY METHOD
select *from PAYMENTS;
select PAYMENT_METHOD,
COUNT(*) AS PAYMENT_TRANSACTIONS,
SUM(AMOUNT_PAID) AS AMOUNT_COLLECTED
FROM PAYMENTS
WHERE PAYMENT_STATUS = 'PAID'
GROUP BY PAYMENT_METHOD
order by AMOUNT_COLLECTED DESC;



-- 13. ORDERS ABOVE THE OVERALL AVERAGE VALUE 
select ORDER_ID , TOTAL_AMOUNT, ORDER_STATUS
 FROM ORDERS
 WHERE TOTAL_AMOUNT > (
 select AVG(TOTAL_AMOUNT) 
 FROM ORDERS
 ) 
 order by TOTAL_AMOUNT DESC;
 
 
 -- 14. DAILY ORDER TREND
 select *FROM ORDERS;
 
 select DATE(ORDER_DATETIME) AS ORDER_DATE,
 COUNT(*) AS TOTAL_ORDERS,
 SUM(TOTAL_AMOUNT) AS ORDER_VALUE
 FROM ORDERS
 group by DATE(ORDER_DATETIME)
 ORDER BY ORDER_DATE;
 
 -- 15. RESTAURANT MENU PRICE ANALYSIS
 select R.RESTAURANT_NAME ,
 COUNT(M.ITEM_ID) AS MENU_ITEM_COUNT,
 ROUND(AVG(M.PRICE),2) AS AVERAGE_MENU_PRICE,
 MIN(M.PRICE) AS LOWEST_ITEM_PRICE,
 MAX(M.PRICE) AS HIGHEST_ITEM_PRICE
 FROM RESTAURANTS R
 LEFT JOIN MENU_ITEMS M ON R.RESTAURANT_ID = M.RESTAURANT_ID
 group by R.RESTAURANT_ID, R.RESTAURANT_NAME
 ORDER BY AVERAGE_MENU_PRICE DESC ;
 
 
 
 -- CERATE A VIEW (RESTAURANT PERFORMANCE SUMMARY)
 
 
 CREATE VIEW RESTAURANT_PERFORMANCE_SUMMARY AS 
 select
 R.RESTAURANT_ID ,
 R.RESTAURANT_NAME,
 R.CUISINE_TYPE ,
 coalesce(O.TOTAL_ORDERS, 0) AS TOTAL_ORDERS,
 coalesce(O.DELIVERED_ORDER_VALUE, 0) AS DELIVERED_ORDER_VALUE,
 RT.AVERAGE_RATING
 FROM RESTAURANTS R
 LEFT JOIN (
 SELECT 
 RESTAURANT_ID,
 COUNT(*) AS TOTAL_ORDERS,
 SUM(CASE WHEN ORDER_STATUS = 'DELIVERED'
 THEN TOTAL_AMOUNT ELSE 0 END ) AS DELIVERED_ORDER_VALUE
 FROM ORDERS 
 GROUP BY RESTAURANT_ID
 ) O 
 ON R.RESTAURANT_ID = O.RESTAURANT_ID
 LEFT JOIN (
 SELECT 
 RESTAURANT_ID,
 ROUND(AVG(RATING),2) AS AVERAGE_RATING
 FROM RATINGS
 GROUP BY RESTAURANT_ID
 ) RT
 ON R.RESTAURANT_ID = RT.RESTAURANT_ID;

 -- TEST THE VIEW
 select *FROM RESTAURANT_PERFORMANCE_SUMMARY;
 
 select RESTAURANT_NAME , DELIVERED_ORDER_VALUE
 FROM RESTAURANT_PERFORMANCE_SUMMARY 
 ORDER BY DELIVERED_ORDER_VALUE DESC;
 
 
 -- STORED PROCEDURE(CUSTOMER ORDER HISTORY)
 DELIMITER //
 CREATE procedure GetCustomerOrderHistory(IN P_CUSTOMER_ID INT)
 BEGIN
 select 
 O.ORDER_ID,
 O.ORDER_DATETIME,
 R.RESTAURANT_NAME,
 O.ORDER_STATUS,
 O.TOTAL_AMOUNT
 FROM ORDERS O
 JOIN RESTAURANTS R
 ON O.RESTAURANT_ID = R.RESTAURANT_ID
 WHERE O.CUSTOMER_ID = P_CUSTOMER_ID
 ORDER BY O.ORDER_DATETIME DESC;
 
 select 
 O.ORDER_ID,
 P.PAYMENT_METHOD,
 P.PAYMENT_STATUS,
 P.AMOUNT_PAID
 FROM ORDERS O
 JOIN PAYMENTS P
 ON O.ORDER_ID = P.ORDER_ID
 WHERE O.CUSTOMER_ID = P_CUSTOMER_ID
 ORDER BY O.ORDER_DATETIME DESC;
 END //
 DELIMITER ;
 
 
 -- TEST THE PROCEDURE
 CALL GETCUSTOMERORDERHISTORY(1);
 
-- PRACTICE DML OPERATIONS

-- UPDATE A MENU ITEM PRICE
UPDATE MENU_ITEMS
SET PRICE = 275.00
WHERE ITEM_ID =1 ;


-- CHANGE AN ORDER STATUS

UPDATE ORDERS 
SET ORDER_STATUS = 'DELIVERED'
WHERE ORDER_ID = 6;

SELECT ORDER_ID , ORDER_STATUS
FROM ORDERS
WHERE ORDER_ID = 6;

-- DELETE A RATING
delete FROM RATINGS
WHERE ORDER_ID = 8;


/*  BUSINESS INSIGHTS
 1. Total Order Values
 It helps the business understand the total revenue generated from orders.
   Track overall sales performance. 
   Business can compare total sales across different periods to identify growth or decline.

2. Number of Orders by Status
Identifies how many orders are delivered, pending, cancelled or processing. 
Management can investigate cancelltion reasons and improve order processing.

3. Restaurant-wise orders and Sales
Shows which restaurant receive the highest number of orders and generate the highest sales.
 
 4. Top-Selling Menu Items by Quantity
 identifies the most frequently ordered food items , understand customer food preferences 
 and shows which menu items have higher demand.
 
 5. revenue By Cuisine Type
 Identifies which cuisine generate the highest revenue. 
 shows which cuisine categories perform better.
 
 6. Average Order Value 
  Calculates the average amount customers spend per order.
  
7. Customers with more than one order
Identifies repat customers , shows how many customers order multiple times 
and help measure customer retention

8. Pending or Unpaid Payments
Identifies orders with pending payments,helps track payment collection issues.
Shows which customers have payments pending.
  
9. Average Restaurant Rating
Identifies highly rated and low-rated restaurants also helps to understand customer satisfaction.
Shows the number of customer reviews for each restaurant.

10. Delivery Time in Minutes
Calculates the time taken to deliver an order after pickup , helps identify delayed deliveries and
shows delivery speed.

11. Average Delivery Time by partner
Compares delivery partner performance , identifies partners with faster or slower delivery times.
Helps measure delivery efficiency.

12. Payment Collection by Mthod
Identifies which payment method is used most frequently, shows the total amount collected through each payment method.


13. Orders Above the Overall Average value
 Identifies orders with a value higher than the average order value, helps identify high-value transactions.
 Shows how frequently customers place expensive orders.


14. Daily Order Trend
Shows how many orders are received each day, identifies high-demand and low-demand days.
Helps track daily sales performance.

15. Restaurant Menu Price Analysis
Identifies restaurants with higher and lower average menu prices, shows the cheapest and most expensive menu items.
Helps compare restaurant pricing strategies.


*/

-- EXTENSION TASKS
-- 1. 
select *FROM CUSTOMERS;
SELECT C.CUSTOMER_NAME
FROM CUSTOMERS C
LEFT JOIN ORDERS O
ON C.CUSTOMER_ID=O.CUSTOMER_ID
WHERE O.ORDER_STATUS= 'NEVER PLCED'
group by C.CUSTOMER_NAME
;

show tables;
-- 2.
SHOW TABLES;
select *FROM ORDERS;
select *FROM RESTAURANTS;




SELECT r.restaurant_id,r.restaurant_name,
SUM(o.total_amount) AS delivered_order_value,
RANK() OVER (ORDER BY SUM(o.total_amount) DESC) AS Restaurant_rank
FROM restaurants r
JOIN orders o ON r.restaurant_id = o.restaurant_id
WHERE o.order_status = 'Delivered'
GROUP BY r.restaurant_id,r.restaurant_name;




-- 3.

SELECT *FROM ORDER_ITEMS; 
select *FROM MENU_ITEMS;
select *FROM RESTAURANTS;
select *FROM ORDERS;


    
    SELECT
    r.restaurant_name,
    m.item_name,
    SUM(oi.quantity) AS total_orders
FROM orders o
JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id
JOIN order_itemS oi
    ON o.order_id = oi.order_id
JOIN menu_items m
    ON oi.item_id = m.item_id
GROUP BY
    r.restaurant_name,
    m.item_name
ORDER BY total_orders DESC;



-- 4

select *FROM ORDERS;
select year(order_datetime) as Year_sales,
month(order_datetime) as Month_sales,
count(order_id) as Total_orders,
sum(total_amount) as Total_sales,
avg(total_amount) as Avg_sales
from orders
where order_status = 'delivered'
group by year(order_datetime),month(order_datetime)
order by Year_sales,Month_sales;

-- 5
select
o.order_id,
o.total_amount as order_total,
p.amount_paid as paid_amount,
(o.total_amount - p.amount_paid) as difference,
CASE
WHEN o.total_amount = p.amount_paid THEN 'Matched'
WHEN o.total_amount > p.amount_paid THEN 'Underpaid'
ELSE 'Overpaid'
END AS payment_status
from orders o
join payments p on o.order_id = p.order_id
where o.total_amount <> p.amount_paid;


-- 6
show tables;
select *from deliveries;
select *from delivery_partners;


select dp.partner_name, d.delivery_status
from deliveries d
left join 
delivery_partners dp 
on dp.partner_id = d.partner_id
where delivery_status in ('not yet delivered','assigned');
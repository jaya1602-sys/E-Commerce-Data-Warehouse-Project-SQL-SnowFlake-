--- SQL SnowFlake Project ---

--- E-Commerce Data Warehouse Project(SQL + SnowFlake) ---

Step 1:
 --- CREATE DATABASE AND SCHEMAS

 --- Create Database

     create database ecommerce_dw;

 --- Create Schemas

     create schema raw;         
     create schema staging;      
     create schema warehouse;

 --- ARCHITECTURE

    Raw ---> Source Data
    Staging ---> Cleaned Data
    Warehouse ---> Analytics Tables

Step 2:
 --- CREATE RAW TABLES

 --- Create Customers

    create or replace table raw.customers(
    customer_id int,
    customer_name varchar,
    email varchar,
    city varchar
    );

 --- Create Products

    create or replace table raw.products(
    product_id int,
    product_name varchar,
    category varchar,
    price int
    );

 --- Create Orders

    create or replace table raw.orders(
    order_id int,
    customer_id int,
    product_id int,
    order_date date,
    quantity int
    );

 --- Create Payments

    create or replace table raw.payments(
    payment_id int,
    order_id int,
    payment_method varchar,
    amount int
    );

Step 3:
 --- INSERT THE TABLE VALUES

 --- Insert Table Customers

   insert into raw.customers values
   (101,'Arun','arun101@gmail.com','Chennai'),
   (102,'Priya','priya102@gmail.com','Bangalore'),
   (103,'Karthik','karthik103@gmail.com','Hyderabad'),
   (104,'Divya','divya104@gmail.com','Chennai'),
   (105,'Rahul','rahul105@gmail.com','Mumbai'),
   (106,'Jaya','jaya106@gmail.com','Delhi'),
   (107,'Vijay','vijiay107@gmail.com','Chennai'),
   (108,'Anitha','anitha108@gmail.com','Bangalore'),
   (109,'Aresh','aresh109@gmail.com','Mumbai'),
   (110,'Sneha','sneha110@gmail.com','Delhi'),
   (111,'Ragunath','ragunath111@gmail.com','Chennai'),
   (112,'Sara','sara112@gmail.com ','Bangalore'),
   (113,'Ramesh','ramesh113@gmail.com','Hyderabad'),
   (114,'Lakshmi','lakshmi114@gmail.com','Chennai'),
   (115,'Suresh','suresh115@gmail.com','Coimbatore'),
   (116,'Meena','meena116@gmail.com','Madurai'),
   (117,'Arvind','arvind117@gmail.com','Salem'),
   (118,'Kavya','kavya118@gmail.com','Trichy'),
   (119,'Manoj','manoj119@gmail.com','Mumbai'),
   (120,'Deepa','deepa120@gmail.com','Delhi'),
   (121,'Kiran','kiran121@gmail.com','Bangalore'),
   (122,'Nisha','nisha122@gmail.com','Hyderabad'),
   (123,'Prakash','prakash123@gmail.com','Chennai'),
   (124,'Divya','divya124@gmail.com','Pune'),
   (125,'Sanjay','sanjay125@gmail.com','Kolkata'),
   (126,'Ritu','ritu126@gmail.com','Delhi'),
   (127,'Ajay','ajay127@gmail.com','Mumbai'),
   (128,'Pooja','pooja128@gmail.com','Bangalore'),
   (129,'Varun','varun129@gmail.com','Chennai'),
   (130,'Keerthi','keerthi130@gmail.com','Hyderabad'),
   (131,'Harish','harish131@gmail.com','Coimbatore'),
   (132,'Swathi','swathi132@gmail.com','Madurai'),
   (133,'Naveen','naveen133@gmail.com','Trichy'),
   (134,'Asha','asha134@gmail.com','Salem'),
   (135,'Vinod','vinod135@gmail.com','Delhi'),
   (136,'Bhavya','bhavya136@gmail.com','Bangalore'),
   (137,'Ravi','ravi137@gmail.com','Chennai'),
   (138,'Neha','neha138@gmail.com','Mumbai'),
   (139,'Arun','arun139@gmail.com','Hyderabad'),
   (140,'Priya','priya140@gmail.com','Pune'),
   (141,'Karthik','karthik141@gmail.com','Chennai'),
   (142,'Sneha','sneha142@gmail.com','Delhi'),
   (143,'Rohit','rohit143@gmail.com','Mumbai'),
   (144,'Anjali','anjali144@gmail.com','Bangalore'),
   (145,'Siddharth','siddharth145@gmail.com','Hyderabad'),
   (146,'Pavithra','pavithra146@gmail.com','Chennai');

 --- Insert Table Products

   insert into raw.products values
   (1001,'Laptop','Electronics',60000),
   (1002,'Mobile','Electronics',25000),
   (1003,'Headphones','Accessories',3000),
   (1004,'Keyboard','Accessories',1500),
   (1005,'Mouse','Accessories',800),
   (1006,'Tablet','Electronics',20000),
   (1007,'Monitor','Electronics',12000),
   (1008,'Speaker','Accessories',4000),
   (1009,'Webcam','Electronics',3500),
   (1010,'Power Bank','Accessories',1200),
   (1011,'USB Cable','Accessories',300),
   (1012,'Laptop Stand','Accessories',900),
   (1013,'External Hard Disk','Electronics',5500),
   (1014,'Printer','Electronics',7000),
   (1015,'Router','Electronics',2500),
   (1016,'Microphone','Electronics',3200),
   (1017,'Smart Watch','Electronics',8000),
   (1018,'Gaming Mouse','Accessories',1500),
   (1019,'Gaming Keyboard','Accessories',2500),
   (1020,'LED Monitor','Electronics',12000),
   (1021,'Bluetooth Speaker','Accessories',2200),
   (1022,'Charger','Accessories',600),
   (1023,'Tablet','Electronics',18000),
   (1024,'Camera','Electronics',25000),
   (1025,'Tripod','Accessories',1800),
   (1026,'Projector','Electronics',30000),
   (1027,'HDMI Cable','Accessories',400),
   (1028,'Cooling Pad','Accessories',1000),
   (1029,'Graphics Card','Electronics',45000),
   (1030,'SSD','Electronics',6500),
   (1031,'RAM','Electronics',3500),
   (1032,'Smart TV','Electronics',40000),
   (1033,'Sound Bar','Electronics',7000),
   (1034,'VR Headset','Electronics',15000),
   (1035,'Drone','Electronics',50000),
   (1036,'Fitness Band','Electronics',3000),
   (1037,'Electric Kettle','Home Appliances',2000),
   (1038,'Mixer Grinder','Home Appliances',4500),
   (1039,'Air Fryer','Home Appliances',7000),
   (1040,'Induction Stove','Home Appliances',3500),
   (1041,'Vacuum Cleaner','Home Appliances',8000),
   (1042,'Hair Dryer','Personal Care',1500),
   (1043,'Trimmer','Personal Care',1200),
   (1044,'Electric Toothbrush','Personal Care',2200),
   (1045,'Water Purifier','Home Appliances',12000),
   (1046,'Ceiling Fan','Home Appliances',3000);

   --- Insert into Orders
   
   insert into raw.orders values
   (201,103,1008,'2025-01-10',1),
   (202,107,1012,'2025-01-12',2),
   (203,101,1005,'2025-01-15',3),
   (204,110,1018,'2025-01-15',2),
   (205,104,1003,'2025-01-18',4),
   (206,115,1020,'2025-02-01',1),
   (207,102,1011,'2025-02-10',1),
   (208,108,1007,'2025-02-12',2),
   (209,106,1005,'2025-02-15',1),
   (210,111,1014,'2025-02-18',5),
   (211,120,1030,'2025-02-20',2),
   (212,134,1015,'2025-02-22',1),
   (213,109,1009,'2025-02-25',3),
   (214,145,1042,'2025-02-28',2),
   (215,118,1021,'2025-03-01',4),
   (216,121,1017,'2025-03-03',1),
   (217,130,1035,'2025-03-05',2),
   (218,142,1048,'2025-03-08',3),
   (219,115,1010,'2025-03-10',1),
   (220,127,1027,'2025-03-12',2),
   (221,133,1040,'2025-03-14',1),
   (222,146,1033,'2025-03-16',4),
   (223,119,1012,'2025-03-18',2),
   (224,138,1045,'2025-03-20',3),
   (225,144,1024,'2025-03-22',1),
   (226,129,1038,'2025-03-24',2),
   (227,150,1049,'2025-03-26',5),
   (228,137,1006,'2025-03-28',1),
   (229,141,1022,'2025-03-30',2),
   (230,125,1031,'2025-04-02',3),
   (231,132,1044,'2025-04-04',2),
   (232,147,1018,'2025-04-06',1),
   (233,111,1036,'2025-04-08',3),
   (234,124,1007,'2025-04-10',2),
   (235,139,1041,'2025-04-12',4),
   (236,128,1013,'2025-04-14',1),
   (237,143,1026,'2025-04-16',2),
   (238,116,1039,'2025-04-18',3),
   (239,148,1047,'2025-04-20',1),
   (240,135,1019,'2025-04-22',2),
   (241,122,1004,'2025-04-24',2),
   (242,149,1046,'2025-04-26',1),
   (243,140,1032,'2025-04-28',3),
   (244,131,1025,'2025-04-30',2),
   (245,117,1016,'2025-05-02',4),
   (246,136,1043,'2025-05-04',1),
   (247,123,1028,'2025-05-06',2),
   (248,112,1002,'2025-05-08',3),
   (249,126,1037,'2025-05-10',1),
   (250,114,1023,'2025-05-12',2);

 --- Insert into Payments

   insert into raw.payments values
   (6001,201,'UPI',3500),
   (6002,202,'Credit Card',5200),
   (6003,203,'UPI',9000),
   (6004,204,'Debit Card',4800),
   (6005,205,'UPI',7200),
   (6006,206,'Credit Card',6000),
   (6007,207,'Debit Card',3100),
   (6008,208,'UPI',4500),
   (6009,209,'Credit Card',3700),
   (6010,210,'UPI',8200),
   (6011,211,'Debit Card',4200),
   (6012,212,'UPI',2500),
   (6013,213,'Credit Card',7800),
   (6014,214,'UPI',5200),
   (6015,215,'Debit Card',9100),
   (6016,216,'UPI',3000),
   (6017,217,'Credit Card',4700),
   (6018,218,'UPI',6500),
   (6019,219,'Debit Card',3800),
   (6020,220,'UPI',5600),
   (6021,221,'Credit Card',4900),
   (6022,222,'UPI',7300),
   (6023,223,'Debit Card',5100),
   (6024,224,'UPI',6700),
   (6025,225,'Credit Card',4200),
   (6026,226,'UPI',5400),
   (6027,227,'Debit Card',8600),
   (6028,228,'UPI',2900),
   (6029,229,'Credit Card',4600),
   (6030,230,'UPI',6100),
   (6031,231,'Debit Card',5800),
   (6032,232,'UPI',3400),
   (6033,233,'Credit Card',7200),
   (6034,234,'UPI',3900),
   (6035,235,'Debit Card',8800),
   (6036,236,'UPI',2600),
   (6037,237,'Credit Card',5100),
   (6038,238,'UPI',6400),
   (6039,239,'Debit Card',3700),
   (6040,240,'UPI',5600),
   (6041,241,'Credit Card',4500),
   (6042,242,'UPI',7200),
   (6043,243,'Debit Card',6000),
   (6044,244,'UPI',4800),
   (6045,245,'Credit Card',9100),
   (6046,246,'UPI',3000),
   (6047,247,'Debit Card',5200),
   (6048,248,'UPI',6500),
   (6049,249,'Credit Card',4200),
   (6050,250,'UPI',5800); 

Step 4:
 --- CTAS Transformations

 --- Create Orders

   create or replace table staging.orders_clean as
   select * from raw.orders where quantity>0;

   select * from staging.orders_clean;

 --- Create Customers

   create or replace table staging.customers_clean as
   select * from raw.customers where customer_name is not null;

   select * from staging.customers_clean;

 --- Create Products

   create or replace table staging.products_clean as
   select * from raw.products where price>0;

   select * from staging.products_clean;

 --- Create Payments

   create or replace table staging.payments_clean as
   select * from raw.payments where amount>0;

   select * from staging.payments_clean;

Step 5:
 --- Create Warehouse Fact Table

    ^ Total_sales

    ^ Order_date

    ^ Customer

    ^ Product

 --- Create Sales Fact Table

    create or replace table warehouse.sales_fact as
    select 
    o.order_id,
    o.order_date,
    c.customer_id,
    c.customer_name,
    c.city,
    p.product_id,
    p.product_name,
    p.category,
    p.price,
    o.quantity,
    (o.quantity * p.price) as total_sales
    from staging.orders_clean o
    join staging.customers_clean c
    on o.customer_id=c.customer_id
    join staging.products_clean p
    on o.product_id=p.product_id;

    select * from warehouse.sales_fact; 

Step 5:
 --- Window Functions

 --- Find Top Customers

   select 
   customer_id,
   customer_name,
   SUM(total_sales) as total_spent,
   Rank() over (order by sum(total_sales) desc) as customer_rank
   from warehouse.sales_fact
   group by customer_id,customer_name;

 --- Top 5 Customers

   select *
   from(
   select 
   customer_id,
   customer_name,
   sum(total_sales) as total_spent,
   rank() over (order by sum(total_sales) desc) as customer_rank
   from warehouse.sales_fact
   group by customer_id,customer_name
   )t 
   where customer_rank<=5;

Step 6:
 --- Time Travel (recover deleted data)

 --- 1.Current data check

    select * from sales_fact;

 --- 2.Delete data (demo purpose)

    delete from sales_fact;

 --- 3.Recover using Time Travel

    select * from sales_fact at (offset=>-60); 

 --- 4.Restore table

    create or replace table sales_fact as
    select *
    from sales_fact 
    at (offset=>-60);

    select * from sales_fact;

Step 7:
 --- Zero Copy Clone

    create or replace table warehouse.sales_fact_clone clone sales_fact;

    select * from sales_fact_clone;

Step 8:
 --- Dynamic Table (Daily Sales Summary)
    create or replace dynamic table daily_sales_summary
    target_lag='1 minute'
    warehouse=compute_wh
    as
    select 
    order_date,
    sum(total_sales)as total_daily_sales,
    count(order_id) as total_orders,
    from warehouse.sales_fact
    group by order_date;

    
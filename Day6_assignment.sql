create database Retail_Sales_Db
--Customer Table
CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50) NOT NULL
);
-- Categoried Table
CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL UNIQUE
);
-- Products Table
CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    CategoryID INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (CategoryID)
    REFERENCES Categories(CategoryID)
);
--Orders Table
CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE DEFAULT GETDATE(),

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);
--Order Items Table
CREATE TABLE Order_Items (
    OrderItemID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),

    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID)
);
--Payments Table
CREATE TABLE Payments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    PaymentDate DATE DEFAULT GETDATE(),
    Amount DECIMAL(10,2),
    PaymentMethod VARCHAR(30),
    PaymentStatus VARCHAR(20) DEFAULT 'Pending',

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID)
);
-- Insert
USE Retail_Sales_DB;
GO

INSERT INTO Customers
(CustomerName, Email, Phone, City)
VALUES
('Arun Kumar', 'arun@gmail.com', '9876500001', 'Chennai'),
('Bala Kumar', 'bala@gmail.com', '9876500002', 'Bangalore'),
('Charan Raj', 'charan@gmail.com', '9876500003', 'Chennai'),
('Deepak Raj', 'deepak@gmail.com', '9876500004', 'Mumbai'),
('Elango M', 'elango@gmail.com', '9876500005', 'Delhi'),
('Farhan Ali', 'farhan@gmail.com', '9876500006', 'Chennai'),
('Gokul S', 'gokul@gmail.com', '9876500007', 'Bangalore'),
('Hari Prasad', 'hari@gmail.com', '9876500008', 'Hyderabad'),
('Imran Khan', 'imran@gmail.com', '9876500009', 'Mumbai'),
('Jeeva R', 'jeeva@gmail.com', '9876500010', 'Delhi'),
('Karthik S', 'karthik@gmail.com', '9876500011', 'Chennai'),
('Lokesh M', 'lokesh@gmail.com', '9876500012', 'Pune'),
('Manoj Kumar', 'manoj@gmail.com', '9876500013', 'Bangalore'),
('Naveen Raj', 'naveen@gmail.com', '9876500014', 'Hyderabad'),
('Praveen S', 'praveen@gmail.com', '9876500015', 'Mumbai'),
('Rahul K', 'rahul@gmail.com', '9876500016', 'Chennai'),
('Sanjay M', 'sanjay@gmail.com', '9876500017', 'Delhi'),
('Tamil Selvan', 'tamil@gmail.com', '9876500018', 'Pune'),
('Vijay Kumar', 'vijay@gmail.com', '9876500019', 'Bangalore'),
('Yogesh R', 'yogesh@gmail.com', '9876500020', 'Hyderabad');

-- Insert Categories
INSERT INTO Categories (CategoryName)
VALUES
('Electronics'),
('Accessories'),
('Furniture'),
('Clothing'),
('Footwear'),
('Groceries'),
('Books'),
('Stationery'),
('Sports'),
('Home Appliances'),
('Mobile Phones'),
('Laptops'),
('Computer Hardware'),
('Kitchen Items'),
('Beauty Products'),
('Toys'),
('Watches'),
('Bags'),
('Automotive'),
('Personal Care');

INSERT INTO Products
(ProductName, CategoryID, UnitPrice)
VALUES
('Laptop', 12, 60000),
('Mouse', 2, 500),
('Keyboard', 13, 1500),
('Monitor', 1, 15000),
('Office Chair', 3, 8000),
('T-Shirt', 4, 800),
('Running Shoes', 5, 3000),
('Rice Bag', 6, 1200),
('Notebook', 8, 100),
('Refrigerator', 10, 25000),
('Smartphone', 11, 30000),
('Headphones', 2, 2000),
('Football', 9, 1000),
('Cookware Set', 14, 3500),
('Face Wash', 15, 250),
('Toy Car', 16, 600),
('Smart Watch', 17, 5000),
('Travel Bag', 18, 2500),
('Car Vacuum Cleaner', 19, 4500),
('Shampoo', 20, 350);

INSERT INTO Orders (CustomerID, OrderDate)
VALUES
(1, '2026-01-05'),
(1, '2026-01-15'),
(1, '2026-02-10'),
(1, '2026-03-12'),
(1, '2026-04-05'),

(2, '2026-01-08'),
(2, '2026-01-20'),
(2, '2026-02-15'),
(2, '2026-03-18'),

(3, '2026-01-12'),
(3, '2026-02-22'),

(4, '2026-02-05'),
(4, '2026-03-25'),

(5, '2026-01-25'),
(5, '2026-04-10'),

(6, '2026-02-18'),
(7, '2026-03-05'),
(8, '2026-03-15'),
(9, '2026-04-12'),
(10, '2026-04-20');

INSERT INTO Order_Items
(OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 1, 1, 60000),
(2, 2, 2, 500),
(3, 3, 3, 1500),
(4, 4, 2, 15000),
(5, 5, 1, 8000),

(6, 6, 5, 800),
(7, 7, 2, 3000),
(8, 8, 4, 1200),
(9, 9, 10, 100),
(10, 10, 1, 25000),

(11, 11, 2, 30000),
(12, 12, 3, 2000),
(13, 13, 4, 1000),
(14, 14, 2, 3500),
(15, 15, 5, 250),

(16, 16, 3, 600),
(17, 17, 2, 5000),
(18, 18, 2, 2500),
(19, 19, 1, 4500),
(20, 20, 4, 350);

INSERT INTO Payments
(OrderID, PaymentDate, Amount, PaymentMethod, PaymentStatus)
VALUES
(1, '2026-01-05', 30000, 'UPI', 'Completed'),
(1, '2026-01-05', 30000, 'Card', 'Completed'),

(2, '2026-01-15', 1000, 'UPI', 'Completed'),
(2, '2026-01-15', 0, 'Card', 'Failed'),

(4, '2026-03-12', 15000, 'Card', 'Completed'),
(4, '2026-03-12', 15000, 'UPI', 'Completed'),

(5, '2026-04-05', 4000, 'UPI', 'Completed'),
(5, '2026-04-05', 4000, 'Card', 'Completed'),

(6, '2026-01-08', 4000, 'UPI', 'Completed'),
(8, '2026-02-15', 4800, 'Card', 'Completed'),
(9, '2026-03-18', 1000, 'UPI', 'Completed'),
(10, '2026-01-12', 25000, 'Card', 'Completed'),
(11, '2026-02-22', 60000, 'UPI', 'Completed'),
(13, '2026-03-25', 7000, 'UPI', 'Completed'),
(14, '2026-01-25', 7000, 'Card', 'Completed'),
(15, '2026-04-10', 1250, 'UPI', 'Completed'),
(16, '2026-02-18', 1800, 'Cash', 'Completed'),
(17, '2026-03-05', 10000, 'Card', 'Completed'),
(19, '2026-04-12', 4500, 'UPI', 'Completed'),
(20, '2026-04-20', 1400, 'Card', 'Completed');

-- print all
select * from customers;
select * from categories;
select * from products;
select * from orders;
select * from order_items;
select * from payments;

-- top5 products from revenue(pro_id,pro_name,total_revenue) top5
select top 5 p.productid,p.productname,sum(o.quantity*o.unitprice) as per_product_sales
from products as p
inner join order_Items as o
on p.productid=o.productid 
group by p.productid,p.productname
order by sum(o.quantity*o.unitprice) desc;

-- month wise sales for each product(pro_id,pro_name,revenue for each month)
select month(o.orderdate) as month_name,sum(oi.quantity*oi.unitprice) as total_sales
from orders as o
inner join order_Items as oi
on o.orderId=oi.orderId
group by month(orderdate) 

-- customers with more than three orders(customerid,customername,order count)

select o.customerid,c.customername,count(o.orderid) as order_count from orders as o
inner join customers as c 
on o.customerid=c.customerid
group by o.customerid,c.customername having count(orderid)>=3

-- average basket value per city(averge order sales per city)
select c.city,avg(oi.quantity*oi.unitprice) as order_amount from 
orders as o 
inner join customers as c
on o.customerid=c.customerid
inner join order_items as oi
on o.orderid=oi.orderid
group by c.city;

-- orders without payment
select o.orderid,p.paymentid
from orders as o
left join payments as p
on o.orderid=p.orderid
where p.paymentid is null

-- customers with no orders
select c.customerid,o.orderid 
from customers as c
left join orders as o
on c.customerid=o.customerid
where o.orderid is null
-- category revenue share
select c.categoryid,c.categoryName,sum(oi.quantity*oi.unitprice) as total_revenue,
sum(oi.quantity*oi.unitprice)*100.0/(select sum(quantity*unitprice) from order_items) as revenue_share_percent
from categories as c 
inner join products as p
on c.categoryid=p.categoryid
inner join order_items as oi
on p.productid=oi.productid
group by c.categoryid,c.categoryName

--Use string, date and mathematical functions (UPPER, CONCAT, DATEDIFF, FORMAT, ROUND) to produce customer-friendly output.
SELECT
    c.CustomerID,
    UPPER(CustomerName) AS Customer_Name,
    CONCAT(CustomerName, ' - ', City) AS Customer_Details,
    DATEDIFF(DAY, O.OrderDate, GETDATE()) AS Days_Since_Last_Order,
    FORMAT(O.OrderDate, 'dd-MMM-yyyy') AS Formatted_Order_Date,
    ROUND(OI.TotalAmount, 2) AS Rounded_Order_Amount
FROM Customers AS C
INNER JOIN Orders AS O
    ON C.CustomerID = O.CustomerID
INNER JOIN (
    SELECT
        OrderID,
        SUM(Quantity * UnitPrice) AS TotalAmount
    FROM Order_Items
    GROUP BY OrderID
) AS OI
    ON O.OrderID = OI.OrderID;

    -- find users with incorrect gmail id
    SELECT *
FROM Customers
WHERE REGEXP_LIKE(
    Email,'gmail.com')
-- transaction isolation 
 begin transaction
    update products set unitprice=60000 where productid=1;
    rollback transaction
    select * from products;

begin transaction
   update products set productName='Ps5' where productid=2;
   rollback transaction;
   select * from products
-- exlusive lock for concurrency ( person 2 cannot modify until lock is relased by commit msg)'
 begin transaction
    update products set productName='PS4' where productid=3;
    WAITFOR DELAY '00:00:30';
    commit
set statistics io on
select * from categories where categoryname='Automotive';


-- create the clustered index
set statistics io on
CREATE NONCLUSTERED INDEX IX_categories_categoryid
ON Categories(CategoryID);
set statistics io on
select * from categories where categoryid=3;


-- create the stored procedure
create procedure sp_TotalOrders
@totalcount int output as
begin
select @totalcount=count(*) from orders;
end
go 
declare @total_ord_count int;
execute sp_TotalOrders 
@totalcount=@total_ord_count output;

print @total_ord_count

select * from products;
select * from categories;
-- scalar functions
create function fn_discount_price(@price decimal(10,2))
returns decimal(10,2)
as 
begin
  declare @discounted_price decimal(10,2)
  set @discounted_price=@price-(@price*10/100)
  return @discounted_price
end

select dbo.fn_discount_price(230)

-- inline table valued functions
select * from products;

create function fn_getProductsByCategory(@categoryid int)
returns table
as
return(
select * from products where categoryid=@categoryid)

select * from fn_getProductsByCategory(1);

-- cursors fetching the records (to access the specific record rather than multiple record)
declare ProductCursor Cursor
for
select productid,productname,unitprice from products
--1. open cursor to execute a cursor query
open ProductCursor
--2. declare some variables to insert column records row by row
declare @productid int;
declare @productname varchar(20)
declare @unitprice decimal(10,2)

--3. fetch the first row and insert into variables
fetch next from productcursor
into @productid,@productname,@unitprice
-- process row by row in a while loop
while @@fetch_status=0
  begin
    PRINT CONCAT(@productid, ' ', @productname, ' ', @unitprice);
    fetch next from productcursor 
    into @productid,@productname,@unitprice
  end
close productcursor
deallocate productcursor
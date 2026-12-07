CREATE DATABASE RetailFulfillmentDB;
GO

USE RetailFulfillmentDB;
GO
CREATE TABLE Customers
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    Phone VARCHAR(15),
    City VARCHAR(50),
    CreatedAt DATETIME2 DEFAULT GETDATE()
);

CREATE TABLE Suppliers
(
    SupplierID INT IDENTITY(1,1) PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    ContactPerson VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Email VARCHAR(150)
);

CREATE TABLE Products
(
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    SupplierID INT NOT NULL,
    CostPrice DECIMAL(10,2) NOT NULL,
    SellingPrice DECIMAL(10,2) NOT NULL,
    StockQuantity INT NOT NULL DEFAULT 0,
    ReorderLevel INT NOT NULL DEFAULT 10,

    CONSTRAINT FK_Products_Suppliers
    FOREIGN KEY (SupplierID)
    REFERENCES Suppliers(SupplierID),

    CONSTRAINT CHK_CostPrice
    CHECK (CostPrice >= 0),

    CONSTRAINT CHK_SellingPrice
    CHECK (SellingPrice >= 0),

    CONSTRAINT CHK_Stock
    CHECK (StockQuantity >= 0),

    CONSTRAINT CHK_ReorderLevel
    CHECK (ReorderLevel >= 0)
);
CREATE TABLE Orders
(
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATETIME2 NOT NULL DEFAULT GETDATE(),
    OrderStatus VARCHAR(30) NOT NULL DEFAULT 'Pending',

    CONSTRAINT FK_Orders_Customers
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID),

    CONSTRAINT CHK_OrderStatus
    CHECK (OrderStatus IN
    ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled'))
);
CREATE TABLE OrderItems
(
    OrderItemID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,

    CONSTRAINT FK_OrderItems_Orders
    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),

    CONSTRAINT FK_OrderItems_Products
    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID),

    CONSTRAINT CHK_OrderQuantity
    CHECK (Quantity > 0),

    CONSTRAINT CHK_OrderUnitPrice
    CHECK (UnitPrice >= 0)
);
CREATE TABLE OrderFollowUps
(
    FollowUpID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    FollowUpDate DATETIME2 DEFAULT GETDATE(),
    FollowUpMessage VARCHAR(255),
    FollowUpStatus VARCHAR(30) DEFAULT 'Open',

    CONSTRAINT FK_FollowUps_Orders
    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),

    CONSTRAINT UQ_FollowUp_Order
    UNIQUE (OrderID)
);

INSERT INTO Customers
(CustomerName, Email, Phone, City)
VALUES
('Arun Kumar', 'arun@gmail.com', '9876543210', 'Chennai'),
('Ravi Shankar', 'ravi@gmail.com', '9876543211', 'Bangalore'),
('Priya Sharma', 'priya@gmail.com', '9876543212', 'Hyderabad'),
('Karthik Raj', 'karthik@gmail.com', '9876543213', 'Chennai'),
('Sneha Reddy', 'sneha@gmail.com', '9876543214', 'Mumbai'),
('Vijay Kumar', 'vijay@gmail.com', '9876543215', 'Coimbatore');

INSERT INTO Suppliers
(SupplierName, ContactPerson, Phone, City, Email)
VALUES
('Dell Technologies', 'John David', '9000011111', 'Bangalore', 'dell@gmail.com'),
('HP Suppliers', 'Robert Smith', '9000022222', 'Chennai', 'hp@gmail.com'),
('Logitech Distributors', 'James Wilson', '9000033333', 'Mumbai', 'logitech@gmail.com'),
('Samsung Distributors', 'David Miller', '9000044444', 'Hyderabad', 'samsung@gmail.com');

INSERT INTO Products
(ProductName, SupplierID, CostPrice, SellingPrice, StockQuantity, ReorderLevel)
VALUES
('Dell Laptop', 1, 40000, 50000, 4, 10),
('HP Laptop', 2, 35000, 45000, 25, 10),
('Wireless Mouse', 3, 300, 500, 8, 15),
('Mechanical Keyboard', 3, 800, 1200, 30, 10),
('Samsung Monitor', 4, 8000, 12000, 3, 5),
('USB Cable', 3, 100, 200, 50, 20),
('HP Printer', 2, 5000, 7000, 6, 10),
('Samsung SSD', 4, 3000, 4500, 12, 10);

INSERT INTO Orders
(CustomerID, OrderDate, OrderStatus)
VALUES
(1, '2026-11-15', 'Pending'),
(2, '2026-11-16', 'Pending'),
(3, '2026-11-21', 'Processing'),
(4, '2026-11-22', 'Pending'),
(5, '2026-11-12', 'Shipped'),
(1, '2026-11-18', 'Pending'),
(2, '2026-11-19', 'Delivered'),
(3, '2026-11-20', 'Pending'),
(4, '2026-11-10', 'Pending'),
(5, '2026-11-22', 'Processing'),
(6, '2026-11-23', 'Pending');

INSERT INTO OrderItems
(OrderID, ProductID, Quantity, UnitPrice)
VALUES
-- Order 1
(1, 1, 1, 50000),
(1, 3, 2, 500),

-- Order 2
(2, 2, 1, 45000),
(2, 4, 1, 1200),

-- Order 3
(3, 5, 2, 12000),
(3, 6, 3, 200),

-- Order 4
(4, 3, 2, 500),

-- Order 5
(5, 1, 1, 50000),
(5, 7, 1, 7000),

-- Order 6
(6, 4, 2, 1200),
(6, 8, 1, 4500),

-- Order 7
(7, 2, 1, 45000),

-- Order 8
(8, 5, 1, 12000),
(8, 6, 5, 200),

-- Order 9
(9, 7, 2, 7000),

-- Order 10
(10, 1, 1, 50000),
(10, 3, 1, 500),

-- Order 11
(11, 8, 2, 4500);

SELECT * FROM Customers;
SELECT * FROM Suppliers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderItems;
SELECT * FROM OrderFollowUps;

-- Create vw_OrderSummary (hiding cost price and supplier columns) and vw_LowStock\

create view order_summary as
select 
o.orderid,
c.customername,
o.orderdate,
o.orderstatus,
p.productname,
oi.quantity,
oi.unitprice,
oi.quantity*oi.unitprice as totalamount
from orders as o
inner join customers as c
on o.customerid=c.customerid
inner join orderitems as oi
on o.orderid=oi.orderid
inner join products as p
on oi.productid=p.productid

select * from order_summary

CREATE VIEW vw_LowStock
AS
SELECT
    ProductID,
    ProductName,
    StockQuantity,
    ReorderLevel
FROM Products
WHERE StockQuantity < ReorderLevel;

select * from vw_lowstock

--demonstrate an updatable view with WITH CHECK OPTION.
CREATE OR ALTER VIEW vw_LowStock
AS
SELECT
    ProductID,
    ProductName,
    StockQuantity,
    ReorderLevel
FROM Products
WHERE StockQuantity < ReorderLevel
WITH CHECK OPTION;
GO

UPDATE vw_LowStock
SET StockQuantity = 20
WHERE ProductID = 1;

--Create an indexed view for daily sales totals using SCHEMABINDING and note the restrictions you hit.
select * from orderitems;
select * from orders;

create or alter view dbo.vwTotalsalesbyOrderDate
with schemabinding as
select convert(date,o.orderdate) as orderDate,COUNT_BIG(*) AS TotalOrderLines,sum(oi.quantity*oi.unitprice) as totalsales
from dbo.orders as o
inner join dbo.orderitems as oi
on o.orderid=oi.orderid
group by convert(date,o.orderdate)

CREATE UNIQUE CLUSTERED INDEX
IX_TotalSalesByOrderDate
ON dbo.vwTotalSalesByOrderDate(OrderDate);
GO

SELECT *
FROM dbo.vwTotalSalesByOrderDate 
ORDER BY OrderDate;

--Write usp_PlaceOrder with input parameters and an OUTPUT parameter returning the order number; 
--validate stock, insert the order and lines and update stock in one transaction with TRY...CATCH.

CREATE OR ALTER PROCEDURE dbo.usp_PlaceOrder
(
    @CustomerID INT,
    @ProductID INT,
    @Quantity INT,
    @NewOrderID INT OUTPUT
)
AS
BEGIN
    SET NOCOUNT ON;

    SET @NewOrderID = NULL;

    BEGIN TRY

        BEGIN TRANSACTION;

        -- Step 1: Validate quantity
        IF @Quantity <= 0
        BEGIN
            THROW 50001, 'Quantity must be greater than zero.', 1;
        END;

        -- Step 2: Validate customer
        IF NOT EXISTS
        (
            SELECT 1
            FROM dbo.Customers
            WHERE CustomerID = @CustomerID
        )
        BEGIN
            THROW 50002, 'Customer does not exist.', 1;
        END;

        -- Step 3: Reduce stock only if sufficient
        UPDATE dbo.Products
        SET StockQuantity = StockQuantity - @Quantity
        WHERE ProductID = @ProductID
          AND StockQuantity >= @Quantity;

        IF @@ROWCOUNT = 0
        BEGIN
            THROW 50003, 'Product does not exist or insufficient stock.', 1;
        END;

        -- Step 4: Insert order
        INSERT INTO dbo.Orders
        (CustomerID, OrderDate, OrderStatus)
        VALUES
        (@CustomerID, GETDATE(), 'Pending');

        -- Step 5: Capture generated OrderID
        SET @NewOrderID = SCOPE_IDENTITY();

        -- Step 6: Insert order item
        INSERT INTO dbo.OrderItems
        (OrderID, ProductID, Quantity, UnitPrice)
        SELECT
            @NewOrderID,
            ProductID,
            @Quantity,
            SellingPrice
        FROM dbo.Products
        WHERE ProductID = @ProductID;

        -- Step 7: Commit
        COMMIT TRANSACTION;

        PRINT 'Order placed successfully.';

    END TRY

    BEGIN CATCH

        IF XACT_STATE() <> 0
        BEGIN
            ROLLBACK TRANSACTION;
        END;

        SET @NewOrderID = NULL;

        THROW;

    END CATCH;
END;
GO

DECLARE @OrderNumber INT;

EXEC dbo.usp_PlaceOrder
    @CustomerID = 1,
    @ProductID = 1,
    @Quantity = 2,
    @NewOrderID = @OrderNumber OUTPUT;

SELECT @OrderNumber AS GeneratedOrderID;
select * from orders;

--	Create a scalar function fn_OrderTotalWithTax and an inline table-valued function for a customer's orders; compare them with the procedure.
create or alter function dbo.totalProfit(@SellingPrice decimal(10,2),@CostPrice decimal(10,2))
returns decimal
as 
begin
  declare @profit decimal(10,2);
  set @profit=@SellingPrice-@CostPrice
  return @profit
end

-- to call scalar function
select dbo.totalProfit(30000,25000) as total_profit;

-- inline table-valued function for a customer's orders; compare them with the procedure.
create or alter function fn_getCustomerOrderById(@customerid int)
returns table as
return(
select o.orderid,o.customerid,c.customername,o.orderstatus,o.orderdate
from orders as o
inner join customers as c
on o.customerid=c.customerid
where o.customerid=@customerid)

select * from fn_getCustomerOrderById(1)

--Write a cursor (FAST_FORWARD) that creates follow-up rows for orders pending for more than three days, 
--then rewrite it as a set-based statement and compare.


DECLARE @OrderID INT;
DECLARE @OrderDate DATETIME2;

DECLARE OrderFollowUpCursor
CURSOR LOCAL FAST_FORWARD
FOR
SELECT
    o.OrderID,
    o.OrderDate
FROM Orders o
WHERE o.OrderStatus = 'Pending'
  AND o.OrderDate < DATEADD(DAY, -3, GETDATE())
  AND NOT EXISTS
  (
      SELECT 1
      FROM OrderFollowUps f
      WHERE f.OrderID = o.OrderID
  );

OPEN OrderFollowUpCursor;

FETCH NEXT FROM OrderFollowUpCursor
INTO @OrderID, @OrderDate;

WHILE @@FETCH_STATUS = 0
BEGIN

    INSERT INTO OrderFollowUps
    (
        OrderID,
        FollowUpDate,
        FollowUpMessage,
        FollowUpStatus
    )
    VALUES
    (
        @OrderID,
        GETDATE(),
        'Order pending for more than 3 days',
        'Open'
    );

    FETCH NEXT FROM OrderFollowUpCursor
    INTO @OrderID, @OrderDate;

END;

CLOSE OrderFollowUpCursor;
DEALLOCATE OrderFollowUpCursor;

SELECT *
FROM OrderFollowUps
ORDER BY FollowUpID;
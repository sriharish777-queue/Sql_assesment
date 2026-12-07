create database RetailDb
use Retaildb
CREATE TABLE Supplier (
    SupplierID INT IDENTITY(1,1) PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    SupplierPhone VARCHAR(15) NOT NULL
);
CREATE TABLE Category (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Warehouse (
    WarehouseID INT IDENTITY(1,1) PRIMARY KEY,
    WarehouseName VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Product (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    SKU VARCHAR(20) UNIQUE NOT NULL,
    ProductName VARCHAR(100) NOT NULL,

    CategoryID INT NOT NULL,
    SupplierID INT NOT NULL,

    FOREIGN KEY (CategoryID)
    REFERENCES Category(CategoryID),

    FOREIGN KEY (SupplierID)
    REFERENCES Supplier(SupplierID)
);
CREATE TABLE Stock (
    StockID INT IDENTITY(1,1) PRIMARY KEY,

    ProductID INT NOT NULL,
    WarehouseID INT NOT NULL,

    Quantity INT DEFAULT 0 CHECK (Quantity >= 0),

    ReorderLevel INT DEFAULT 10,

    FOREIGN KEY (ProductID)
    REFERENCES Product(ProductID),

    FOREIGN KEY (WarehouseID)
    REFERENCES Warehouse(WarehouseID),

    UNIQUE (ProductID, WarehouseID)
);

CREATE SEQUENCE PurchaseOrderSeq
START WITH 1001
INCREMENT BY 1;

CREATE TABLE PurchaseOrder
(
    PurchaseOrderID INT IDENTITY(1,1) PRIMARY KEY,

    PONumber BIGINT NOT NULL UNIQUE
        DEFAULT (NEXT VALUE FOR PurchaseOrderSeq),

    SupplierID INT NOT NULL,

    OrderDate DATE DEFAULT GETDATE(),

    FOREIGN KEY (SupplierID)
    REFERENCES Supplier(SupplierID)
);
GO

-- inserting values
INSERT INTO Supplier (SupplierName, SupplierPhone)
VALUES
('ABC Suppliers', '9876543210'),
('XYZ Traders', '9876543211'),
('Global Supplies', '9876543212'),
('Tech Distributors', '9876543213'),
('Prime Suppliers', '9876543214'),
('Smart Traders', '9876543215'),
('City Distributors', '9876543216'),
('National Supplies', '9876543217'),
('Metro Suppliers', '9876543218'),
('Universal Traders', '9876543219');

INSERT INTO Category (CategoryName)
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
('Home Appliances');

INSERT INTO Warehouse (WarehouseName)
VALUES
('Chennai'),
('Bangalore'),
('Mumbai'),
('Delhi'),
('Hyderabad'),
('Kolkata'),
('Pune'),
('Coimbatore'),
('Jaipur'),
('Kochi');

INSERT INTO Product
(SKU, ProductName, CategoryID, SupplierID)
VALUES
('P101', 'Laptop', 1, 1),
('P102', 'Mouse', 2, 2),
('P103', 'Keyboard', 2, 3),
('P104', 'Monitor', 1, 4),
('P105', 'Office Chair', 3, 5),
('P106', 'T-Shirt', 4, 6),
('P107', 'Shoes', 5, 7),
('P108', 'Rice Bag', 6, 8),
('P109', 'Notebook', 8, 9),
('P110', 'Refrigerator', 10, 10);

INSERT INTO Stock
(ProductID, WarehouseID, Quantity, ReorderLevel)
VALUES
(1, 1, 50, 10),
(2, 1, 100, 20),
(3, 2, 75, 15),
(4, 2, 40, 10),
(5, 3, 30, 5),
(6, 4, 90, 20),
(7, 5, 60, 15),
(8, 6, 120, 25),
(9, 7, 200, 30),
(10, 8, 25, 5);

INSERT INTO PurchaseOrder (SupplierID)
VALUES
(1), (2), (3), (4), (5),
(6), (7), (8), (9), (10);

select * from dbo.supplier;
-- output clause
-- inserted output
insert into supplier 
output
inserted.supplierid
values('DFG Traders','9837589809');

-- updated output
update supplier 
set supplierName='Metro Traders' 
output
deleted.supplierName as del_sup__name,
inserted.supplierName as ins_sup_name
where SupplierId=9;


CREATE DATABASE Retail1DB;
GO

USE Retail1DB;
GO
CREATE TABLE ProductPrice
(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    CostPrice DECIMAL(10,2) NOT NULL,
    SellingPrice DECIMAL(10,2) NOT NULL
);

INSERT INTO ProductPrice VALUES
(1, 'Laptop', 30000, 40000),
(2, 'Mobile', 10000, 15000),
(3, 'Headphone', 1000, 2000),
(4, 'Keyboard', 500, 1000),
(5, 'Mouse', 300, 600);

SELECT * FROM ProductPrice;

CREATE TABLE PriceAudit
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    OldPrice DECIMAL(10,2),
    NewPrice DECIMAL(10,2),
    ChangedBy VARCHAR(128),
    ChangedAt DATETIME2
);

CREATE TABLE RejectedPriceAudit
(
    RejectID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    CostPrice DECIMAL(10,2),
    AttemptedPrice DECIMAL(10,2),
    AttemptedBy VARCHAR(128),
    AttemptedAt DATETIME2,
    Reason VARCHAR(200)
);
GO

CREATE TRIGGER trg_PriceAudit
ON ProductPrice
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO PriceAudit
    (
        ProductID,
        OldPrice,
        NewPrice,
        ChangedBy,
        ChangedAt
    )
    SELECT
        i.ProductID,
        d.SellingPrice,
        i.SellingPrice,
        SYSTEM_USER,
        SYSDATETIME()
    FROM inserted i
    INNER JOIN deleted d
        ON i.ProductID = d.ProductID
    WHERE i.SellingPrice <> d.SellingPrice;
END;
GO

CREATE TRIGGER trg_ValidatePrice
ON ProductPrice
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF UPDATE(ProductID)
    BEGIN
        RAISERROR('ProductID cannot be changed.', 10, 1);
        RETURN;
    END;

    IF EXISTS
    (
        SELECT 1
        FROM inserted
        WHERE SellingPrice < CostPrice
    )
    BEGIN
        INSERT INTO RejectedPriceAudit
        (
            ProductID,
            CostPrice,
            AttemptedPrice,
            AttemptedBy,
            AttemptedAt,
            Reason
        )
        SELECT
            ProductID,
            CostPrice,
            SellingPrice,
            SYSTEM_USER,
            SYSDATETIME(),
            'Selling price is below cost price'
        FROM inserted
        WHERE SellingPrice < CostPrice;

        RAISERROR('Update rejected: Price below cost.',
                  10, 1);

        RETURN;
    END;

    UPDATE p
    SET
        p.ProductName = i.ProductName,
        p.CostPrice = i.CostPrice,
        p.SellingPrice = i.SellingPrice
    FROM ProductPrice p
    INNER JOIN inserted i
        ON p.ProductID = i.ProductID;
END;
GO

UPDATE ProductPrice
SET SellingPrice = 35000
WHERE ProductID = 1;

SELECT * FROM ProductPrice;
SELECT * FROM PriceAudit;

UPDATE ProductPrice
SET SellingPrice = 25000
WHERE ProductID = 1;

SELECT * FROM ProductPrice;
SELECT * FROM RejectedPriceAudit;

UPDATE ProductPrice
SET SellingPrice = SellingPrice * 1.10;

SELECT * FROM ProductPrice;
SELECT * FROM PriceAudit;

UPDATE ProductPrice
SET SellingPrice = CostPrice - 100
WHERE ProductID IN (1, 2, 3);

SELECT * FROM ProductPrice;
SELECT * FROM RejectedPriceAudit;

CREATE PROCEDURE sp_ProductReport
    @SortColumn NVARCHAR(128),
    @SortDirection NVARCHAR(100),
    @MinPrice DECIMAL(10,2) = 0
AS
BEGIN
    SET NOCOUNT ON;

    IF @SortColumn IS NULL OR @SortColumn NOT IN
    (
        'ProductID',
        'ProductName',
        'CostPrice',
        'SellingPrice'
    )
    BEGIN
        THROW 50001, 'Invalid sort column.', 1;
    END;

    SET @SortDirection = UPPER(@SortDirection);

    IF @SortDirection IS NULL OR
       @SortDirection NOT IN ('ASC', 'DESC')
    BEGIN
        THROW 50002, 'Invalid sort direction.', 1;
    END;

    DECLARE @SQL NVARCHAR(MAX);

    SET @SQL =
        N'SELECT * FROM ProductPrice
          WHERE SellingPrice >= @Price
          ORDER BY '
        + QUOTENAME(@SortColumn)
        + N' ' + @SortDirection;

    EXEC sp_executesql
        @SQL,
        N'@Price DECIMAL(10,2)',
        @Price = @MinPrice;
END;
GO
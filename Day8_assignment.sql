create database bank_funds_db
use bank_funds_db;
-- Accounts table
CREATE TABLE Accounts
(
    AccountID INT PRIMARY KEY,
    AccountHolderName VARCHAR(100) NOT NULL,
    Balance DECIMAL(18,2) NOT NULL,
    AccountStatus VARCHAR(20) NOT NULL
        DEFAULT 'ACTIVE',
    CONSTRAINT CK_Accounts_Balance
        CHECK (Balance >= 0),
    CONSTRAINT CK_Accounts_Status
       CHECK (AccountStatus IN ('ACTIVE', 'INACTIVE', 'BLOCKED'))
);
--Account Transactions Table
CREATE TABLE AccountTransactions
(
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    FromAccountID INT NOT NULL,
    ToAccountID INT NOT NULL,
    Amount DECIMAL(18,2) NOT NULL,
    TransactionDate DATETIME2 DEFAULT SYSDATETIME(),
    TransactionStatus VARCHAR(20) DEFAULT 'PENDING',

    CONSTRAINT FK_Transactions_FromAccount
        FOREIGN KEY (FromAccountID)
        REFERENCES Accounts(AccountID),

    CONSTRAINT FK_Transactions_ToAccount
        FOREIGN KEY (ToAccountID)
        REFERENCES Accounts(AccountID),

    CONSTRAINT CK_Transaction_Amount
        CHECK (Amount > 0),

    CONSTRAINT CK_Transaction_DifferentAccounts
        CHECK (FromAccountID <> ToAccountID),

    CONSTRAINT CK_Transaction_Status
        CHECK (TransactionStatus IN ('PENDING', 'SUCCESS', 'FAILED'))
);
-- Transaction fees table
CREATE TABLE TransactionFees
(
    FeeID INT IDENTITY(1,1) PRIMARY KEY,
    TransactionID INT NOT NULL,
    FeeAmount DECIMAL(10,2) NOT NULL,
    FeeDate DATETIME2 DEFAULT SYSDATETIME(),

    CONSTRAINT FK_Fees_Transaction
        FOREIGN KEY (TransactionID)
        REFERENCES AccountTransactions(TransactionID),

    CONSTRAINT CK_Fee_Amount
        CHECK (FeeAmount >= 0)
);
-- account statement table
CREATE TABLE AccountStatement
(
    StatementID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT NOT NULL,
    TransactionID INT NOT NULL,
    EntryType VARCHAR(10) NOT NULL,
    Amount DECIMAL(18,2) NOT NULL,
    StatementDate DATETIME2 DEFAULT SYSDATETIME(),

    CONSTRAINT FK_Statement_Account
        FOREIGN KEY (AccountID)
        REFERENCES Accounts(AccountID),

    CONSTRAINT FK_Statement_Transaction
        FOREIGN KEY (TransactionID)
        REFERENCES AccountTransactions(TransactionID),

    CONSTRAINT CK_Statement_Type
        CHECK (EntryType IN ('DEBIT', 'CREDIT')),

    CONSTRAINT CK_Statement_Amount
        CHECK (Amount > 0)
);

-- inserting values 
INSERT INTO Accounts
(AccountID, AccountHolderName, Balance, AccountStatus)
VALUES
(1, 'Arun', 46000, 'ACTIVE'),
(2, 'Bala', 32500, 'ACTIVE'),
(3, 'Charan', 47500, 'ACTIVE'),
(4, 'David', 22000, 'ACTIVE'),
(5, 'Ezhil', 62000, 'ACTIVE'),
(6, 'Farhan', 15000, 'ACTIVE'),
(7, 'Gokul', 40000, 'ACTIVE'),
(8, 'Harish', 20000, 'ACTIVE'),
(9, 'Imran', 35000, 'INACTIVE'),
(10, 'John', 10000, 'BLOCKED');

INSERT INTO AccountTransactions
(FromAccountID, ToAccountID, Amount, TransactionDate, TransactionStatus)
VALUES
(1, 2, 5000, '2026-11-10 10:00:00', 'SUCCESS'),
(2, 3, 2500, '2026-11-11 11:30:00', 'SUCCESS'),
(4, 5, 3000, '2026-11-12 12:15:00', 'SUCCESS'),
(5, 1, 1000, '2026-11-13 14:00:00', 'SUCCESS'),
(7, 8, 4000, '2026-11-14 15:30:00', 'SUCCESS'),
(1, 10, 2000, '2026-11-15 16:00:00', 'FAILED');

INSERT INTO TransactionFees
(TransactionID, FeeAmount, FeeDate)
VALUES
(1, 10, '2026-11-10 10:00:05'),
(2, 5,  '2026-11-11 11:30:05'),
(3, 8,  '2026-11-12 12:15:05'),
(4, 2,  '2026-11-13 14:00:05'),
(5, 8,  '2026-11-14 15:30:05');

INSERT INTO AccountStatement
(AccountID, TransactionID, EntryType, Amount, StatementDate)
VALUES
-- Transaction 1: Arun to Bala
(1, 1, 'DEBIT',  5000, '2026-11-10 10:00:00'),
(2, 1, 'CREDIT', 5000, '2026-11-10 10:00:00'),

-- Transaction 2: Bala to Charan
(2, 2, 'DEBIT',  2500, '2026-11-11 11:30:00'),
(3, 2, 'CREDIT', 2500, '2026-11-11 11:30:00'),

-- Transaction 3: David to Ezhil
(4, 3, 'DEBIT',  3000, '2026-11-12 12:15:00'),
(5, 3, 'CREDIT', 3000, '2026-11-12 12:15:00'),

-- Transaction 4: Ezhil to Arun
(5, 4, 'DEBIT',  1000, '2026-11-13 14:00:00'),
(1, 4, 'CREDIT', 1000, '2026-11-13 14:00:00'),

-- Transaction 5: Gokul to Harish
(7, 5, 'DEBIT',  4000, '2026-11-14 15:30:00'),
(8, 5, 'CREDIT', 4000, '2026-11-14 15:30:00');

select * from accounts;
select * from accountstatement;
select * from transactionfees;
select * from accounttransactions;

-- Write the transfer script with BEGIN TRAN, COMMIT and ROLLBACK using TRY...CATCH and 
--THROW; validate the balance and the account status before debiting.


DECLARE @Amount DECIMAL(18,2) = 2000;

BEGIN TRY

    BEGIN TRANSACTION;

    -- Check sender balance and status
    IF NOT EXISTS (
        SELECT 1
        FROM Accounts
        WHERE AccountID = 1
          AND AccountStatus = 'ACTIVE'
          AND Balance >= @Amount
    )
        THROW 50001, 'Invalid sender or insufficient balance', 1;

    -- Check receiver status
    IF NOT EXISTS (
        SELECT 1
        FROM Accounts
        WHERE AccountID = 2
          AND AccountStatus = 'ACTIVE'
    )
        THROW 50002, 'Receiver account is not active', 1;

    -- Deduct money from sender
    UPDATE Accounts
    SET Balance = Balance - @Amount
    WHERE AccountID = 1;

    -- Add money to receiver
    UPDATE Accounts
    SET Balance = Balance + @Amount
    WHERE AccountID = 2;

    -- Save transaction
    INSERT INTO AccountTransactions
    (FromAccountID, ToAccountID, Amount, TransactionStatus)
    VALUES (1, 2, @Amount, 'SUCCESS');

    COMMIT TRANSACTION;

    PRINT 'Transfer successful';

END TRY

BEGIN CATCH

    ROLLBACK TRANSACTION;

    PRINT 'Transfer failed';
    PRINT ERROR_MESSAGE();

END CATCH;

-- Force a failure after the debit and show that the rollback leaves balances unchanged; use XACT_STATE() in the CATCH block.
-- Check balances before transaction
SELECT AccountID, AccountHolderName, Balance
FROM Accounts
WHERE AccountID IN (1, 2);

DECLARE @Amount DECIMAL(18,2) = 2000;

BEGIN TRY

    BEGIN TRANSACTION;

    -- Step 1: Debit sender
    UPDATE Accounts
    SET Balance = Balance - @Amount
    WHERE AccountID = 1;

    PRINT 'Sender debited successfully';

    -- Step 2: Force an error
    THROW 50001, 'Forced failure after debit', 1;

    -- Step 3: Credit receiver (will not execute)
    UPDATE Accounts
    SET Balance = Balance + @Amount
    WHERE AccountID = 2;

    COMMIT TRANSACTION;

END TRY

BEGIN CATCH

    PRINT 'Error occurred: ' + ERROR_MESSAGE();

    -- Check transaction state
    IF XACT_STATE() = -1
    BEGIN
        PRINT 'Transaction is uncommittable. Rolling back.';
        ROLLBACK TRANSACTION;
    END

    ELSE IF XACT_STATE() = 1
    BEGIN
        PRINT 'Transaction is active. Rolling back.';
        ROLLBACK TRANSACTION;
    END

    ELSE
    BEGIN
        PRINT 'No active transaction.';
    END

END CATCH;

-- Check balances after rollback
-- Check balances before transaction
SELECT AccountID, AccountHolderName, Balance
FROM Accounts
WHERE AccountID IN (1, 2);

DECLARE @Amount DECIMAL(18,2) = 2000;

BEGIN TRY

    BEGIN TRANSACTION;

    -- Step 1: Debit sender
    UPDATE Accounts
    SET Balance = Balance - @Amount
    WHERE AccountID = 1;

    PRINT 'Sender debited successfully';

    -- Step 2: Force an error
    THROW 50001, 'Forced failure after debit', 1;

    -- Step 3: Credit receiver (will not execute)
    UPDATE Accounts
    SET Balance = Balance + @Amount
    WHERE AccountID = 2;

    COMMIT TRANSACTION;

END TRY

BEGIN CATCH

    PRINT 'Error occurred: ' + ERROR_MESSAGE();

    -- Check transaction state
    IF XACT_STATE() = -1
    BEGIN
        PRINT 'Transaction is uncommittable. Rolling back.';
        ROLLBACK TRANSACTION;
    END

    ELSE IF XACT_STATE() = 1
    BEGIN
        PRINT 'Transaction is active. Rolling back.';
        ROLLBACK TRANSACTION;
    END

    ELSE
    BEGIN
        PRINT 'No active transaction.';
    END

END CATCH;

-- Check balances after rollback
SELECT AccountID, AccountHolderName, Balance
FROM Accounts
WHERE AccountID IN (1, 2);


-- Use SAVE TRANSACTION to roll back only the fee posting and retain the transfer.
DECLARE @Amount DECIMAL(18,2) = 2000;
DECLARE @Fee DECIMAL(18,2) = 10;
DECLARE @TransactionID INT;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Transfer amount from sender to receiver
    UPDATE Accounts
    SET Balance = Balance - @Amount
    WHERE AccountID = 1;

    UPDATE Accounts
    SET Balance = Balance + @Amount
    WHERE AccountID = 2;

    -- Save the transaction details
    INSERT INTO AccountTransactions
        (FromAccountID, ToAccountID, Amount, TransactionStatus)
    VALUES
        (1, 2, @Amount, 'SUCCESS');

    SET @TransactionID = SCOPE_IDENTITY();

    -- Create a savepoint before posting the fee
    SAVE TRANSACTION FeeSavepoint;

    BEGIN TRY
        -- Insert transaction fee
        INSERT INTO TransactionFees (TransactionID, FeeAmount)
        VALUES (@TransactionID, @Fee);

        -- Generate an error to test rollback
        THROW 50001, 'Fee posting failed', 1;
    END TRY

    BEGIN CATCH
        PRINT 'Fee posting failed';

        -- Roll back only the fee operation
        IF XACT_STATE() = 1
        BEGIN
            ROLLBACK TRANSACTION FeeSavepoint;
            PRINT 'Fee posting rolled back';
        END
        ELSE
        BEGIN
            THROW;
        END
    END CATCH;

    -- Commit the successful transfer
    COMMIT TRANSACTION;
    PRINT 'Transfer completed successfully';

END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    PRINT ERROR_MESSAGE();
END CATCH;

-- Demonstrate a deadlock using two sessions that update two accounts in opposite order; read the deadlock graph and fix it with a consistent lock order.
BEGIN TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 100
WHERE AccountID = 1;

WAITFOR DELAY '00:00:10';

UPDATE Accounts
SET Balance = Balance + 100
WHERE AccountID = 2;

COMMIT TRANSACTION;


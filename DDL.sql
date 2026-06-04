CREATE DATABASE IF NOT EXISTS RetailStoreDB;
USE RetailStoreDB;

CREATE TABLE IF NOT EXISTS Customers (
    CustomerID   INT            NOT NULL,
    Name         VARCHAR(100)   NOT NULL,
    Email        VARCHAR(100)   NOT NULL,
    Phone        VARCHAR(15)    NOT NULL,
    CONSTRAINT PK_Customers  PRIMARY KEY (CustomerID),
    CONSTRAINT UQ_Customers_Email UNIQUE (Email)
);

CREATE TABLE IF NOT EXISTS Products (
    ProductID       INT              NOT NULL,
    ProductName     VARCHAR(100)     NOT NULL,
    Price           DECIMAL(10, 2)   NOT NULL,
    StockQuantity   INT              NOT NULL DEFAULT 0,
    CONSTRAINT PK_Products        PRIMARY KEY (ProductID),
    CONSTRAINT CHK_Products_Price CHECK (Price > 0)
);

CREATE TABLE IF NOT EXISTS Orders (
    OrderID       INT              NOT NULL,
    CustomerID    INT              NOT NULL,
    OrderDate     DATE             NOT NULL,
    TotalAmount   DECIMAL(10, 2)   NOT NULL DEFAULT 0.00,
    CONSTRAINT PK_Orders           PRIMARY KEY (OrderID),
    CONSTRAINT FK_Orders_Customer  FOREIGN KEY (CustomerID)
        REFERENCES Customers (CustomerID)
);

-- ============================================================
--  5. ORDERDETAILS TABLE
-- ============================================================
CREATE TABLE IF NOT EXISTS OrderDetails (
    OrderDetailID   INT   NOT NULL,
    OrderID         INT   NOT NULL,
    ProductID       INT   NOT NULL,
    Quantity        INT   NOT NULL,
    CONSTRAINT PK_OrderDetails         PRIMARY KEY (OrderDetailID),
    CONSTRAINT CHK_OrderDetails_Qty    CHECK (Quantity > 0),
    CONSTRAINT FK_OrderDetails_Order   FOREIGN KEY (OrderID)
        REFERENCES Orders (OrderID),
    CONSTRAINT FK_OrderDetails_Product FOREIGN KEY (ProductID)
        REFERENCES Products (ProductID)
);

ALTER TABLE Customers ADD COLUMN Address VARCHAR(255);
ALTER TABLE Products ADD COLUMN Category VARCHAR(50);
ALTER TABLE Products DROP COLUMN StockQuantity;


CREATE TABLE Accessories_Archive AS
    SELECT *, CURRENT_DATE AS ArchivedOn FROM Accessories;
DROP TABLE IF EXISTS Accessories;
/*******************************************************************************

   Project: Customer-Product Relational Model

   Description: Script to create the core schema and apply subsequent updates.

   Author: Billel Chami

   Date: 2026-03-13

*******************************************************************************/



-- ==========================================

-- 1. INITIAL SCHEMA CREATION

-- ==========================================



-- CUSTOMER: Stores unique identity and contact info.

CREATE TABLE CUSTOMER (

    Customer_id   VARCHAR2(20),

    Customer_Name VARCHAR2(20) NOT NULL,

    Customer_Tel  NUMBER,

    -- Senior Tip: Explicitly name constraints for easier debugging later.

    CONSTRAINT PK_Customer PRIMARY KEY (Customer_id)

);



-- PRODUCT: Catalog of items available for sale.

CREATE TABLE PRODUCT (

    Product_id   VARCHAR2(20),

    Product_Name VARCHAR2(20) NOT NULL,

    Price        NUMBER,

    CONSTRAINT PK_Product PRIMARY KEY (Product_id),

    -- Business Logic: Prices must be positive.

    CONSTRAINT CHK_Price_Positive CHECK (Price > 0)

);



-- ORDERS: Transactional table linking customers to products.

CREATE TABLE ORDERS (

    Customer_id  VARCHAR2(20),

    Product_id   VARCHAR2(20),

    Quantity     NUMBER,

    Total_amount NUMBER,

    -- Referential Integrity: Linking to parent tables.

    CONSTRAINT FK_Order_Customer FOREIGN KEY (Customer_id) REFERENCES CUSTOMER(Customer_id),

    CONSTRAINT FK_Order_Product  FOREIGN KEY (Product_id)  REFERENCES PRODUCT(Product_id)

);



-- ==========================================

-- 2. SCHEMA ALTERATIONS (Migration)

-- ==========================================



-- Requirement: Add Category to PRODUCT

ALTER TABLE PRODUCT 

ADD Category VARCHAR2(20);



-- Requirement: Add OrderDate to ORDERS with a default value.

-- Using SYSDATE ensures the DB handles the timestamp automatically.

ALTER TABLE ORDERS 

ADD OrderDate DATE DEFAULT SYSDATE;



-- ==========================================

-- 3. VERIFICATION

-- ==========================================

-- Use these to describe the tables and confirm the structure in Oracle/SQL Plus.

-- DESC CUSTOMER;

-- DESC PRODUCT;

-- DESC ORDERS;

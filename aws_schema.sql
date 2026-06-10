CREATE DATABASE aws_purchase_management;
USE aws_purchase_management;

-- =============================
-- DROP TABLES (safe rerun order)
-- =============================
DROP TABLE IF EXISTS account_region;
DROP TABLE IF EXISTS usage_log;
DROP TABLE IF EXISTS account_manager_assignment;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS support_ticket;
DROP TABLE IF EXISTS region;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS purchase;
DROP TABLE IF EXISTS aws_account;
DROP TABLE IF EXISTS aws_service;
DROP TABLE IF EXISTS customer;

-- =============================
-- CREATE TABLES
-- =============================
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL UNIQUE,
    billing_address VARCHAR(200),
    email VARCHAR(100),
    tax_id VARCHAR(30),
    phone_number VARCHAR(30)
);

CREATE TABLE aws_account (
    account_id INT PRIMARY KEY,
    account_name VARCHAR(100) NOT NULL,
    customer_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE aws_service (
    service_id INT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    product_code VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    current_unit_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE purchase (
    purchase_id INT PRIMARY KEY,
    purchase_date DATE NOT NULL,
    unit_price_at_purchase DECIMAL(10,2) NOT NULL,
    customer_id INT NOT NULL,
    service_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (service_id) REFERENCES aws_service(service_id)
);

CREATE TABLE invoice (
    invoice_id INT PRIMARY KEY,
    purchase_id INT NOT NULL,
    invoice_date DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(30) NOT NULL,
    FOREIGN KEY (purchase_id) REFERENCES purchase(purchase_id)
);

CREATE TABLE payment (
    payment_id INT PRIMARY KEY,
    invoice_id INT NOT NULL,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    amount_paid DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (invoice_id) REFERENCES invoice(invoice_id)
);

CREATE TABLE support_ticket (
    ticket_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    issue_type VARCHAR(100) NOT NULL,
    priority_level VARCHAR(30) NOT NULL,
    created_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL
);

CREATE TABLE account_manager_assignment (
    assignment_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    employee_id INT NOT NULL,
    assignment_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (employee_id) REFERENCES employee(employee_id)
);

CREATE TABLE usage_log (
    usage_id INT PRIMARY KEY,
    account_id INT NOT NULL,
    service_id INT NOT NULL,
    usage_date DATE NOT NULL,
    usage_hours INT NOT NULL,
    cost DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (account_id) REFERENCES aws_account(account_id),
    FOREIGN KEY (service_id) REFERENCES aws_service(service_id)
);

CREATE TABLE region (
    region_id INT PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL,
    country VARCHAR(50) NOT NULL
);

CREATE TABLE account_region (
    account_id INT NOT NULL,
    region_id INT NOT NULL,
    PRIMARY KEY (account_id, region_id),
    FOREIGN KEY (account_id) REFERENCES aws_account(account_id),
    FOREIGN KEY (region_id) REFERENCES region(region_id)
);

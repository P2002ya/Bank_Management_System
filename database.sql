-- Create database
CREATE DATABASE IF NOT EXISTS bankSystem;
USE bankSystem;

-- Signup  
CREATE TABLE signup (
    form_no        VARCHAR(30) PRIMARY KEY,
    name           VARCHAR(30),
    father_name    VARCHAR(30),
    DOB            VARCHAR(30),
    gender         VARCHAR(30),
    email          VARCHAR(60),
    marital_status VARCHAR(30),
    address        VARCHAR(60),
    city           VARCHAR(30),
    pincode        VARCHAR(30),
    state          VARCHAR(50)
);

-- Signup Step 2 (Additional Details)
CREATE TABLE signuptwo (
    form_no        VARCHAR(30),
    religion       VARCHAR(50),
    category       VARCHAR(50),
    income         VARCHAR(50),
    education      VARCHAR(100),
    occupation     VARCHAR(100),
    pan            VARCHAR(20),
    aadhaar        VARCHAR(20),
    scitizen       VARCHAR(10),
    eAccount       VARCHAR(10),
    FOREIGN KEY (form_no) REFERENCES signup(form_no)
);

-- Signup Step 3 (Account Details)
CREATE TABLE signupthree (
    form_no      VARCHAR(30) PRIMARY KEY,
    account_type VARCHAR(50),
    card_number  VARCHAR(16) UNIQUE,
    pin          VARCHAR(10),
    facilities   VARCHAR(255),
    FOREIGN KEY (form_no) REFERENCES signup(form_no)
);

-- Login Details (Card + PIN)
CREATE TABLE login (
    card_number VARCHAR(16) PRIMARY KEY,
    pin         VARCHAR(10) NOT NULL,
    form_no     VARCHAR(30),
    FOREIGN KEY (form_no) REFERENCES signupthree(form_no)
);

-- Bank Transactions
CREATE TABLE bank (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    pin          VARCHAR(10),
    txn_date     VARCHAR(50),   
    type         VARCHAR(20),    
    amount       INT,
    FOREIGN KEY (pin) REFERENCES login(pin)
);

-- Sample Data (for testing)
INSERT INTO login (card_number, pin, form_no) VALUES ('1218', '1234', '349');

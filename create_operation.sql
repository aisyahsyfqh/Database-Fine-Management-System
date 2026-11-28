/* Create Database*/
CREATE DATABASE IF NOT EXISTS UMT_fine;
USE UMT_fine;

CREATE TABLE UMT_User (
    user_ID VARCHAR(10) NOT NULL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(50),
    phone_number VARCHAR(15),
    user_status VARCHAR(10)
);

CREATE TABLE Security_Personnel (
    personnel_ID VARCHAR(10) NOT NULL PRIMARY KEY,
    personnel_name VARCHAR(100) NOT NULL,
    personnel_email VARCHAR(50),
    personnel_phoneNo VARCHAR(15)
);

CREATE TABLE Fine (
    fine_ID VARCHAR(10) NOT NULL PRIMARY KEY,
    user_ID VARCHAR(10) NOT NULL,
    personnel_ID VARCHAR(10) NOT NULL,
    fine_description VARCHAR(50),
    fine_date DATE,
    fine_time TIME,
    fine_status VARCHAR(10) DEFAULT 'Unpaid',

    CONSTRAINT fk_fine_user
        FOREIGN KEY (user_ID)
        REFERENCES UMT_User(user_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_fine_personnel
        FOREIGN KEY (personnel_ID)
        REFERENCES Security_Personnel(personnel_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Payment (
    payment_ID INT NOT NULL PRIMARY KEY,
    fine_ID VARCHAR(10) NOT NULL,
    payment_amount DECIMAL(10,2),
    payment_date DATE,
    receipt_number INT,

    CONSTRAINT fk_payment_fine
        FOREIGN KEY (fine_ID)
        REFERENCES Fine(fine_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Report (
    report_ID INT NOT NULL PRIMARY KEY,
    report_type VARCHAR(50) NOT NULL,
    generated_date DATE NOT NULL,
    total_fines INT,
    pending_fines INT
);

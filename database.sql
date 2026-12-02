CREATE DATABASE IF NOT EXISTS employee_management_system
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE employee_management_system;

CREATE TABLE IF NOT EXISTS users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('admin','staff') NOT NULL
);

CREATE TABLE IF NOT EXISTS departments (
  department_id INT AUTO_INCREMENT PRIMARY KEY,
  department_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT
);

CREATE TABLE IF NOT EXISTS positions (
  position_id INT AUTO_INCREMENT PRIMARY KEY,
  position_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT
);

CREATE TABLE IF NOT EXISTS employees (
  employee_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  contact_number VARCHAR(20),
  address TEXT,
  department_id INT NOT NULL,
  position_id INT NOT NULL,
  date_hired DATE NOT NULL,
  CONSTRAINT fk_employee_department FOREIGN KEY (department_id)
    REFERENCES departments(department_id),
  CONSTRAINT fk_employee_position FOREIGN KEY (position_id)
    REFERENCES positions(position_id)
);

INSERT IGNORE INTO departments(department_name,description) VALUES
('Information Technology','IT Department'),
('Human Resources','HR Department'),
('Accounting','Accounting Department');

INSERT IGNORE INTO positions(position_name,description) VALUES
('IT Officer','Manages computer systems'),
('HR Officer','Supports employee management'),
('Accountant','Handles financial records');

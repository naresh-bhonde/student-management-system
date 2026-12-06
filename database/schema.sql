CREATE DATABASE IF NOT EXISTS sms_db;
USE sms_db;

CREATE TABLE IF NOT EXISTS students (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    roll_no    VARCHAR(20)  NOT NULL UNIQUE,
    email      VARCHAR(100) NOT NULL,
    phone      VARCHAR(15),
    department VARCHAR(50)  NOT NULL,
    year       TINYINT      NOT NULL CHECK (year BETWEEN 1 AND 4),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO students (name, roll_no, email, phone, department, year) VALUES
('Amit Patil',  'IT2024001', 'amit@example.com',  '9876543210', 'Information Technology', 2),
('Sneha Kulkarni', 'IT2024002', 'sneha@example.com', '9123456780', 'Information Technology', 2);

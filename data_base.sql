CREATE DATABASE bookings;

USE bookings;





create table admins (
    id int auto_increment primary key,
    username varchar(50) not null,
    password varchar(255) not null,
    role enum('admin', 'user') not null
);

insert into admins (username, password, role) 
values ('hany', md5('2004'), 'admin');










CREATE TABLE reservations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    national_id VARCHAR(14) NOT NULL,
    room_id INT NOT NULL,
    people INT NOT NULL CHECK (people > 0),
    check_in DATE NOT NULL,
    check_out DATE NOT NULL
);

CREATE TABLE forAdmin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(255) NOT NULL,
    national_id VARCHAR(14) NOT NULL,
    time DATETIME DEFAULT CURRENT_TIMESTAMP,
    branch VARCHAR(150) NOT NULL,
    room_id INT NOT NULL,
    room_type VARCHAR(150) NOT NULL,
    cost DECIMAL(10, 2) NOT NULL,
    people INT NOT NULL CHECK (people > 0),
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    email VARCHAR(150) not null
);

CREATE TABLE sharm (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_type VARCHAR(150) NOT NULL,
    area INT NOT NULL CHECK (area > 0),
    cost DECIMAL(10, 2) NOT NULL,
    state ENUM('Available', 'Booked', 'Maintenance') NOT NULL DEFAULT 'Available',
    check_in DATE DEFAULT NULL,
    check_out DATE DEFAULT NULL
);

INSERT INTO sharm (room_type, area, cost) VALUES 
('single', 15, 150),
('single', 15, 150),
('single', 20, 200),
('single', 20, 200),
('single', 25, 300),
('single', 25, 300),
('single', 30, 400),
('single', 30, 400),
('double', 30, 400),
('double', 30, 400),
('double', 35, 500),
('double', 35, 500),
('double', 40, 600),
('double', 40, 600),
('double', 50, 800),
('double', 50, 800),
('suits', 90, 1000),
('suits', 90, 1000),
('suits', 100, 1200),
('suits', 100, 1200),
('suits', 120, 1400),
('suits', 120, 1400),
('suits', 120, 1600),
('suits', 120, 1600);

CREATE TABLE marsa_matrouh (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_type VARCHAR(150) NOT NULL,
    area INT NOT NULL CHECK (area > 0),
    cost DECIMAL(10, 2) NOT NULL,
    state ENUM('Available', 'Booked', 'Maintenance') NOT NULL DEFAULT 'Available',
    check_in DATE DEFAULT NULL,
    check_out DATE DEFAULT NULL
);

INSERT INTO marsa_matrouh (room_type, area, cost) VALUES 
('single', 15, 150),
('single', 15, 150),
('single', 20, 200),
('single', 20, 200),
('single', 25, 300),
('single', 25, 300),
('single', 30, 400),
('single', 30, 400),
('double', 30, 400),
('double', 30, 400),
('double', 35, 500),
('double', 35, 500),
('double', 40, 600),
('double', 40, 600),
('double', 50, 800),
('double', 50, 800),
('suits', 90, 1000),
('suits', 90, 1000),
('suits', 100, 1200),
('suits', 100, 1200),
('suits', 120, 1400),
('suits', 120, 1400),
('suits', 120, 1600),
('suits', 120, 1600);

CREATE TABLE aswan (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_type VARCHAR(150) NOT NULL,
    area INT NOT NULL CHECK (area > 0),
    cost DECIMAL(10, 2) NOT NULL,
    state ENUM('Available', 'Booked', 'Maintenance') NOT NULL DEFAULT 'Available',
    check_in DATE DEFAULT NULL,
    check_out DATE DEFAULT NULL
);

INSERT INTO aswan (room_type, area, cost) VALUES 
('single', 15, 150),
('single', 15, 150),
('single', 20, 200),
('single', 20, 200),
('single', 25, 300),
('single', 25, 300),
('single', 30, 400),
('single', 30, 400),
('double', 30, 400),
('double', 30, 400),
('double', 35, 500),
('double', 35, 500),
('double', 40, 600),
('double', 40, 600),
('double', 50, 800),
('double', 50, 800),
('suits', 90, 1000),
('suits', 90, 1000),
('suits', 100, 1200),
('suits', 100, 1200),
('suits', 120, 1400),
('suits', 120, 1400),
('suits', 120, 1600),
('suits', 120, 1600);

CREATE TABLE el_luxor (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_type VARCHAR(150) NOT NULL,
    area INT NOT NULL CHECK (area > 0),
    cost DECIMAL(10, 2) NOT NULL,
    state ENUM('Available', 'Booked', 'Maintenance') NOT NULL DEFAULT 'Available',
    check_in DATE DEFAULT NULL,
    check_out DATE DEFAULT NULL
);

INSERT INTO el_luxor (room_type, area, cost) VALUES 
('single', 15, 150),
('single', 15, 150),
('single', 20, 200),
('single', 20, 200),
('single', 25, 300),
('single', 25, 300),
('single', 30, 400),
('single', 30, 400),
('double', 30, 400),
('double', 30, 400),
('double', 35, 500),
('double', 35, 500),
('double', 40, 600),
('double', 40, 600),
('double', 50, 800),
('double', 50, 800),
('suits', 90, 1000),
('suits', 90, 1000),
('suits', 100, 1200),
('suits', 100, 1200),
('suits', 120, 1400),
('suits', 120, 1400),
('suits', 120, 1600),
('suits', 120, 1600);

CREATE TABLE el_alamin (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_type VARCHAR(150) NOT NULL,
    area INT NOT NULL CHECK (area > 0),
    cost DECIMAL(10, 2) NOT NULL,
    state ENUM('Available', 'Booked', 'Maintenance') NOT NULL DEFAULT 'Available',
    check_in DATE DEFAULT NULL,
    check_out DATE DEFAULT NULL
);

INSERT INTO el_alamin (room_type, area, cost) VALUES 
('single', 15, 150),
('single', 15, 150),
('single', 20, 200),
('single', 20, 200),
('single', 25, 300),
('single', 25, 300),
('single', 30, 400),
('single', 30, 400),
('double', 30, 400),
('double', 30, 400),
('double', 35, 500),
('double', 35, 500),
('double', 40, 600),
('double', 40, 600),
('double', 50, 800),
('double', 50, 800),
('suits', 90, 1000),
('suits', 90, 1000),
('suits', 100, 1200),
('suits', 100, 1200),
('suits', 120, 1400),
('suits', 120, 1400),
('suits', 120, 1600),
('suits', 120, 1600);

CREATE TABLE cairo (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_type VARCHAR(150) NOT NULL,
    area INT NOT NULL CHECK (area > 0),
    cost DECIMAL(10, 2) NOT NULL,
    state ENUM('Available', 'Booked', 'Maintenance') NOT NULL DEFAULT 'Available',
    check_in DATE DEFAULT NULL,
    check_out DATE DEFAULT NULL
);

INSERT INTO cairo (room_type, area, cost) VALUES 
('single', 15, 150),
('single', 15, 150),
('single', 20, 200),
('single', 20, 200),
('single', 25, 300),
('single', 25, 300),
('single', 30, 400),
('single', 30, 400),
('double', 30, 400),
('double', 30, 400),
('double', 35, 500),
('double', 35, 500),
('double', 40, 600),
('double', 40, 600),
('double', 50, 800),
('double', 50, 800),
('suits', 90, 1000),
('suits', 90, 1000),
('suits', 100, 1200),
('suits', 100, 1200),
('suits', 120, 1400),
('suits', 120, 1400),
('suits', 120, 1600),
('suits', 120, 1600);

CREATE TABLE hurghada (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_type VARCHAR(150) NOT NULL,
    area INT NOT NULL CHECK (area > 0),
    cost DECIMAL(10, 2) NOT NULL,
    state ENUM('Available', 'Booked', 'Maintenance') NOT NULL DEFAULT 'Available',
    check_in DATE DEFAULT NULL,
    check_out DATE DEFAULT NULL
);

INSERT INTO hurghada (room_type, area, cost) VALUES 
('single', 15, 150),
('single', 15, 150),
('single', 20, 200),
('single', 20, 200),
('single', 25, 300),
('single', 25, 300),
('single', 30, 400),
('single', 30, 400),
('double', 30, 400),
('double', 30, 400),
('double', 35, 500),
('double', 35, 500),
('double', 40, 600),
('double', 40, 600),
('double', 50, 800),
('double', 50, 800),
('suits', 90, 1000),
('suits', 90, 1000),
('suits', 100, 1200),
('suits', 100, 1200),
('suits', 120, 1400),
('suits', 120, 1400),
('suits', 120, 1600),
('suits', 120, 1600);

CREATE TABLE el_giza (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_type VARCHAR(150) NOT NULL,
    area INT NOT NULL CHECK (area > 0),
    cost DECIMAL(10, 2) NOT NULL,
    state ENUM('Available', 'Booked', 'Maintenance') NOT NULL DEFAULT 'Available',
    check_in DATE DEFAULT NULL,
    check_out DATE DEFAULT NULL
);

INSERT INTO el_giza (room_type, area, cost) VALUES 
('single', 15, 150),
('single', 15, 150),
('single', 20, 200),
('single', 20, 200),
('single', 25, 300),
('single', 25, 300),
('single', 30, 400),
('single', 30, 400),
('double', 30, 400),
('double', 30, 400),
('double', 35, 500),
('double', 35, 500),
('double', 40, 600),
('double', 40, 600),
('double', 50, 800),
('double', 50, 800),
('suits', 90, 1000),
('suits', 90, 1000),
('suits', 100, 1200),
('suits', 100, 1200),
('suits', 120, 1400),
('suits', 120, 1400),
('suits', 120, 1600),
('suits', 120, 1600);

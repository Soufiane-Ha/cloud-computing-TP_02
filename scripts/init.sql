CREATE USER 'myuser'@'%' IDENTIFIED BY 'mypass';
GRANT ALL PRIVILEGES ON shop_db.* TO 'myuser'@'%';
FLUSH PRIVILEGES;

CREATE DATABASE IF NOT EXISTS shop_db;
USE shop_db;

CREATE TABLE IF NOT EXISTS cart (
      id INT AUTO_INCREMENT PRIMARY KEY,
      user_id int(100) NOT NULL,
      pid int(100) NOT NULL,
      name varchar(100) NOT NULL,
      price int(10) NOT NULL,
      quantity int(10) NOT NULL,
      image varchar(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS admins (
      id INT AUTO_INCREMENT PRIMARY KEY,
      name varchar(20) NOT NULL,
      password varchar(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS messages (
      id INT AUTO_INCREMENT PRIMARY KEY,
      user_id int(100) NOT NULL,
      name varchar(100) NOT NULL,
      emai varchar(100) NOT NULL,
      number varchar(12) NOT NULL,
      message varchar(500) NOT NULL
);
    
CREATE TABLE IF NOT EXISTS orders (
      id INT AUTO_INCREMENT PRIMARY KEY,
      user_id int(100) NOT NULL,
      name varchar(20) NOT NULL,
      number varchar(10) NOT NULL,
      email varchar(50) NOT NULL,
      method varchar(50) NOT NULL,
      address varchar(500) NOT NULL,
      total_products varchar(1000) NOT NULL,
      total_price int(100) NOT NULL,
      placed_on date NOT NULL DEFAULT current_timestamp(),
      payment_status varchar(20) NOT NULL DEFAULT 'pending'
);

CREATE TABLE IF NOT EXISTS products (
      id INT AUTO_INCREMENT PRIMARY KEY,
      name varchar(100) NOT NULL,
      details varchar(500) NOT NULL,
      price int(10) NOT NULL,
      image_01 varchar(100) NOT NULL,
      image_02 varchar(100) NOT NULL,
      image_03 varchar(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS wishlist (
      id INT AUTO_INCREMENT PRIMARY KEY,
      user_id int(100) NOT NULL,
      pid int(100) NOT NULL,
      name varchar(100) NOT NULL,
      price int(100) NOT NULL,
      image varchar(100) NOT NULL
);




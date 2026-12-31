-- create new database name is e_commerce --
CREATE DATABASE IF NOT EXISTS e_commerce;

USE e_commerce;

SHOW DATABASES;

DROP DATABASE IF EXISTS e_commerce;

-- create category table --
CREATE TABLE category(
    id INT PRIMARY KEY NOT NULL ,
    name VARCHAR(20) NOT NULL CHECK ( CHAR_LENGTH(name) > 3 )
);

-- INSERT data into category table --
    INSERT INTO category(id, name) VALUE (1, 'Electronics');

SELECT * FROM category;

-- create merchants table --
CREATE TABLE merchant(
    id INT PRIMARY KEY NOT NULL,
    name VARCHAR(20) NOT NULL CHECK ( CHAR_LENGTH(name) > 3 )
);

-- INSERT data into merchants table --
    INSERT INTO merchant(id, name) VALUE (1, 'extra');

SELECT * FROM merchant;

-- create products table --
CREATE TABLE product(
    id INT PRIMARY KEY NOT NULL ,
    name VARCHAR(20) NOT NULL CHECK ( CHAR_LENGTH(name) > 3 ),
    price INT NOT NULL CHECK ( (price) > 0 ),
    category_id INT NOT NULL ,
    FOREIGN KEY (category_id) REFERENCES category(id)
);

-- INSERT data into product table --
    INSERT INTO product(id, name, price, category_id)
        VALUES (1, 'iPhone 16', 3799, 1),
               (2, 'iPad Pro' , 4499, 1);

SELECT * FROM product;

-- create merchant_stock table --
CREATE TABLE merchant_stock(
    id INT PRIMARY KEY NOT NULL ,
    product_id INT NOT NULL ,
    merchant_id INT NOT NULL ,
    stock INTEGER NOT NULL CHECK ( (stock) > 10 ),
    FOREIGN KEY (product_id) REFERENCES product(id),
    FOREIGN KEY (merchant_id) REFERENCES merchant(id)
);

--  INSERT data into merchant_stock table --
INSERT INTO merchant_stock(id, product_id, merchant_id, stock)
    VALUES (1, 1, 1, 19),
           (2, 2, 1,20);

SELECT * FROM merchant_stock;

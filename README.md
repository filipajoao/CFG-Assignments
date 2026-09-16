On my API I created a recipe book, which allows user to insert recipes, view them and update if necessary. 

* setup * 

- to create a .env file with MYSQL details:

host=localhost
user=root
password=********
database=book_recipes


- Database:

CREATE DATABASE IF NOT EXISTS book_recipes;

USE book_recipes;

CREATE TABLE IF NOT EXISTS recipes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255),
  category VARCHAR(255) ,
  prep_time INT
);

- run "npm install" on the terminal 




 * What's supposed to happen *

- POST creates a new recipe
- GET shows the what was inserted, in this case a new recipe 
- PUT updates a recipe already in the system
create database nineamproject;
use nineamproject;
select * from employee;
select * from invoice;
select * from customer;

-- SQL PROJECT- MUSIC STORE DATA ANALYSIS 
-- Question Set 1 - Easy 
-- 1. Who is the senior most employee based on job title?
SELECT 
    CONCAT(first_name, ' ', last_name) AS empname, title
FROM
    employee
ORDER BY levels DESC
LIMIT 1; 

-- 2. Which countries have the most Invoices? 
SELECT 
    billing_country, COUNT(*) AS counts
FROM
    invoice
GROUP BY billing_country
ORDER BY counts DESC
LIMIT 1;

-- 3. What are top 3 values of total invoice? 
select * from invoice order by total desc limit 3;

-- 4. Which city has the best customers? We would like to throw a promotional Music 
-- Festival in the city we made the most money. Write a query that returns one city that 
-- has the highest sum of invoice totals. Return both the city name & sum of all invoice totals. 
SELECT 
    billing_city, SUM(total) AS sales
FROM
    invoice
GROUP BY billing_city
ORDER BY sales DESC
LIMIT 1;

-- 5. Who is the best customer? The customer who has spent the most money will be 
-- declared the best customer. Write a query that returns the person who has spent the 
-- most money 
select * from customer;
select * from invoice;
SELECT 
    CONCAT(first_name, ' ', last_name) AS customer_name,
    SUM(total) AS sales
FROM
    invoice i
        INNER JOIN
    customer c ON c.customer_id = i.customer_id
GROUP BY first_name , last_name
ORDER BY sales DESC
LIMIT 1;

-- Question Set 2 – Moderate
-- 1. Write query to return the email, first name, last name, & Genre of all Rock Music 
-- listeners. Return your list ordered alphabetically by email starting with A
use 9amproject;
select * from customer;
select * from genre;
select * from invoice_line;
select * from invoice;
select * from track;

SELECT DISTINCT
    first_name, last_name, email
FROM
    track t
        JOIN
    genre g ON t.genre_id = g.genre_id
        INNER JOIN
    invoice_line i1 ON i1.track_id = t.track_id
        INNER JOIN
    invoice i ON i.invoice_id = i1.invoice_id
        INNER JOIN
    customer c ON c.customer_id = i.customer_id
WHERE
    g.name = 'rock'
ORDER BY email ASC;

-- 2. Let's invite the artists who have written the most rock music in our dataset. Write a 
-- query that returns the Artist name and total track count of the top 10 rock bands

select * from artist;
select * from track;
select * from genre;
select * from album2;
SELECT 
    a1.name, g.name, COUNT(*)
FROM
    genre g
        INNER JOIN
    track t ON t.genre_id = g.genre_id
        INNER JOIN
    album2 a ON a.album_id = t.album_id
        INNER JOIN
    artist a1 ON a1.artist_id = a.artist_id
GROUP BY a1.name , g.name
HAVING g.name = 'rock'
ORDER BY 3 desc
LIMIT 10;

-- 3. Return all the track names that have a song length longer than the average song length. 
-- Return the Name and Milliseconds for each track. Order by the song length with the 
-- longest songs listed first
select * from track;
select avg(milliseconds) from track;
SELECT 
    *
FROM
    track
WHERE
    milliseconds > (SELECT 
            AVG(milliseconds)
        FROM
            track);

-- Question Set 3 – Advance

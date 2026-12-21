# SQL Online Bookstore Project

Analysis Project Overview :-
A comprehensive SQL data analysis project managing and analyzing operations for an online bookstore using PostgreSQL. The project covers the entire data lifecycle-from schema design and data import to basic and advanced analytical querying.

Database Architecture & Setup :-
Designed and implemented a relational schema with three interconnected tables: 
1. Books: Tracks title, author, genre, published year, price, and inventory levels (500 records). 
2. Customers: Manages identity, contact information, and geographic details (500 records).
3. Orders: Links customer purchases to book items, transaction timestamps, quantities, and revenue (500 records).

Data Import:- Executed data import processes using COPY to populate a total of 1,500 records across the database. Key Features & Implementation

Basic Queries :-
Regional & Temporal Filtering:- Segmented orders by customer location (e.g., Canada) and specific date ranges (e.g., November 2023) to isolate regional sales trends. 

Advanced Queries :-
1. Stock & Inventory Valuation:- Computed total available stock and identified back-end demand by quantifying inventory depletion against filled orders.
2. Revenue & Performance Aggregation:- Aggregated total sales revenue, evaluated top-spending customer profiles, and identified high-frequency buyer segments to determine overall customer value.
3. Relational Joins:- Executed complex JOIN operations across books, customers, and orders to correlate book popularity with author performance, analyze sales performance across book genres, and map specific customer spending habits.

Tech Stack :-
Database: PostgreSQL, SQL
Methodology: Relational Database Design, SQL Analytics, Data Import

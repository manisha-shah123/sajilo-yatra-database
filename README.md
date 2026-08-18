# SajiloYatra Database

A relational database system designed for managing an intercity bus booking platform.

## 📌 Overview

SajiloYatra is a relational database project developed to model the core operations of an intercity bus booking system.

The system manages passengers, bookings, tickets, payments, trips, routes, buses, and staff while maintaining relationships between the different entities.

The database was designed using Entity Relationship Modelling and normalized up to Third Normal Form (3NF).

## 🛠️ Technologies

- Oracle SQL
- Oracle SQL Developer
- Relational Database Design
- Entity Relationship Modelling

## 📐 Database Design

### Initial ERD

<p align="center">
  <img src="Diagrams/initial_erd.png" width="850">
</p>

### Final ERD

<p align="center">
  <img src="Diagrams/FInal_erd.png" width="850">
</p>

## 🗃️ Main Entities

- Passenger
- Booking
- Ticket
- Payment
- Trip
- Route
- Bus
- Staff
- Bridge Tables

## 💻 SQL Implementation

The project includes SQL scripts for creating the database structure, inserting sample data, and performing data retrieval and analysis.

### SQL Files

| File | Description |
|---|---|
| `01_create_tables.sql` | Creates the database tables, primary keys, foreign keys, and constraints |
| `02_insert_data.sql` | Inserts sample data into the database tables |
| `03_queries.sql` | Contains SQL queries for data retrieval and analysis |

## 📊 Query Results

### Route Analysis

<p align="center">
  <img src="screenshots/route-analysis.png" width="800">
</p>

### Passenger Booking Analysis

<p align="center">
  <img src="screenshots/passenger-booking-analysis.png" width="800">
</p>

### Revenue Analysis

<p align="center">
  <img src="screenshots/revenue-analysis.png" width="800">
</p>

## 🧠 Key Concepts Demonstrated

- Relational Database Design
- Entity Relationship Modelling
- Database Normalization
- First Normal Form (1NF)
- Second Normal Form (2NF)
- Third Normal Form (3NF)
- Primary and Foreign Keys
- Composite Keys
- Bridge Tables
- Referential Integrity
- SQL Joins
- Aggregate Functions
- GROUP BY
- HAVING
- Subqueries
- Data Analysis

## 📁 Project Structure

```text
SajiloYatra-Database/
│
├── Diagrams/
│   ├── Final_erd.png
│   └── initial_erd.png
│
├── screenshots/
│   ├── passenger-booking-analysis.png
│   ├── revenue-analysis.png
│   └── route-analysis.png
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   └── 03_queries.sql
│
└── business_rule.txt

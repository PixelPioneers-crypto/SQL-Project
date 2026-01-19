# Digital Payments Mahakumbh Mela 2025 - SQL Case Study

Project Overview
The Mahakumbh Mela 2025 was a landmark event for digital transformation in India, with approximately over 85% of transactions being digital. This project is a SQL-based 
Data analysis designed to manage the digital payment ecosystem during the event. 

Database Structure
The project utilizes a relational database named Mahakumbh_Mela, consisting of seven key tables:

- User: Stores personal details of pilgrims, including age and preferred language.
- Vendor: Contains information about the various shops and service providers at the Mela.
- Brand: Stores the information about the different brands associated with the products sold.
- Products: A list of items available for purchase, categorized by type.
- Payments: Detailed logs of every digital transaction, including the method (UPI, Card, etc.).
- User_Purchase_Products: Connects users to the specific products they bought.
- Feedback: Captures user ratings and comments to monitor service quality.

Key Insights & Queries
The SQL script included in this repository answers important business and operational questions using Joins and Subqueries:

- Top Performers: Identifying users who gave 5-star ratings to improve vendor services.
- Financial Tracking: Finding the highest individual payments and total spending per user.
- Consumer Preferences: Analyzing product popularity among users speaking different languages (e.g., Hindi).
- Vendor Analytics: Tracking which vendors are most popular and which brands are most diverse across categories.
- Comprehensive Reporting: Generating full purchase histories with user, product, and vendor names combined.

Tool Used
Database Language: MySQL

Concepts that are Implemented: Data Definition Language (DDL), Data Manipulation Language (DML), Relational Mapping, Complex Joins, and Nested Subqueries.

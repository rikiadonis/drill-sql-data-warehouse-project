# Data Dictionary for Gold Layer

## Overview
The Gold Layer is the business-level data representation, structured to support and use cases It consists of dimension tables and fact tables for specific business metrics.

1. gold.dim_customers
   * **Purpose**: Stores customer details enriched with demographic and geographic data.
   * **Culumns**:

   | **Column Name** | **Data Type** | **Description**                                                                            |
   |-----------------|---------------|--------------------------------------------------------------------------------------------|
   | customer_key    | INT           | Surrogate key unique identifying each customer record in the dimension table               |
   | customer_id     | INT           | Unique numerical identifier assigned to each customer.                                     |
   | customer_number | NVARCHAR      | Alphanumeric identifier representing the customer, used for tracking and referencing       |
   | first_name      | NVARCHAR      | The customer's first name as recorded in the system.                                       |
   | last_name       | NVARCHAR      | The customer's last name or family name.                                                   |
   | country         | NVARCHAR      | The country of residence of the customer (e.g., 'Australia').                              |
   | marital_status  | NVARCHAR      | The marital status of the customer (e.g., 'Married', 'Single').                            |
   | gender          | NVARCHAR      | The gender of the customer (e.g., 'Male', 'Female').                                       |
   | birthdate       | DATE          | The date of birth of the customer, formatted YYYY-MM-DD (e.g., '1996-01-01').              |
   | create_date     | DATE          | The date when the customer record was created in the system.                               | 

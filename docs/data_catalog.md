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

2. gold.dim_products
   * **Purpose**: Provides information about the products an their attributes.
   * **Columns**:

   | **Column Name**      | **Data Type** | **Description**                                                                                                 |
   |----------------------|---------------|-----------------------------------------------------------------------------------------------------------------|
   | product_key          | INT           | Surrogate key uniquely identifying each product record in the product dimension table.                          |
   | product_id           | INT           | A unique numerical identifier assigned to the the product for internal tracking and referencing.                | 
   | product_number       | NVARCHAR      | A structured alphanumeric code representing the product, often used for categorization or inventory.            |
   | product_name         | NVARCHAR      | Descriptive name of the product, including key details, such as type, color and size.                           |
   | category_id          | NVARCHAR      | A unique identifier for the product's category, linking to its high-level classification (e.g., 'Accessories'). |                  
   | category             | NVARCHAR      | A broader classification of the product (e.g., 'Clothing') to group related items.                              |
   | subcategory          | NVARCHAR      | A more detailed classification of the product within category, such as product type (e.g., 'Socks').            |
   | maintenance_required | NVARCHAR      | Indicates whether the product requires maintenance (e.g., 'Yes', 'No').                                         |
   | cost                 | INT           | The cost or base price of the product, measured in monetary units.                                              |
   | product_line         | NVARCHAR      | The specific product line or series which the product belongs (e.g,. 'Road').                                   |
   | start_date           | DATE          | The date when the product became available for sale or use, store in..                                          |

3. gold.fact_sales
   * **Purpose**: Stores transactional sales data for analytical purpose
   * **Columns**:
   
   | **Column Name** | **Data Type** | **Description**                                                                |  
   |-----------------|---------------|--------------------------------------------------------------------------------|
   | order_number    | NVARCHAR      | A unique alphanumeric identifier for each sales order                          |
   | product_key     | NVARCHAR      | Surrogate key linking the order to the product dimension table.                | 
   | customer_key    | NVARCHAR      | Surrogate key linking the order to the customer dimension table.               |
   | order_date      | DATE          | The date when the order was placed.                                            |
   | ship_date       | DATE          | The date when the order was shipped to the customer.                           |
   | due_date        | DATE          | The date when the order payment was due.                                       |
   | sales           | INT           | A total monetary value of the sale for the line item, in whole currency units. |
   | quantity        | INT           | A number of units of the product ordered for the line item.                    |
   | price           | INT           | The price per unit of the product for the line item, in whole currency units.  | 

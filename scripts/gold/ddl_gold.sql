IF OBJECT_ID('gold.dim_customers', U) IS NOT NULL
	DROP VIEW gold.dim_customers
CREATE OR ALTER VIEW gold.dim_customers AS
SELECT
	ROW_NUMBER() OVER(ORDER BY cst_id) customer_key,
	ci.cst_id customer_id,
	ci.cst_number customer_number,
	ci.cst_firstname first_name,
	ci.cst_lastname last_name,
	la.cntry country,
	ci.cst_marital_status marital_status,
	CASE
		WHEN ci.cst_gndr = 'n/a' THEN ISNULL(ca.gen, 'n/a')
		ELSE ci.cst_gndr
	END gender,
	ca.bdate birthdate,
	ci.cst_create_date create_date
FROM silver.crm_cust_info ci
LEFT JOIN silver.erp_cust_az12 ca ON ci.cst_number = ca.cid
LEFT JOIN silver.erp_loc_a101 la ON ci.cst_number = la.cid
GO;
IF OBJECT_ID('gold_dim_products', U) IS NOT NULL
	DROP VIEW gold.dim_products
CREATE OR ALTER VIEW gold.dim_products AS
SELECT
	ROW_NUMBER() OVER(ORDER BY prd_id) product_key,
	pin.prd_id product_id,
	pin.prd_number product_number,
	pin.prd_nm product_name,
	pin.prd_cat category_id,
	cg.cat category,
	cg.subcat subcategory,
	cg.maintenance maintenance_required,
	pin.prd_cost cost,
	pin.prd_line product_line,
	pin.prd_start_dt start_date
FROM silver.crm_prd_info pin
LEFT JOIN  silver.erp_px_cat_g1v2 cg ON pin.prd_cat = cg.id
WHERE prd_end_dt IS NULL
GO;
IF OBJECT_ID('gold.fact_sales', U) IS NOT NULL
	DROP VIEW gold.fact_seles
CREATE OR ALTER VIEW gold.fact_sales AS
SELECT
	sls_ord_num order_number,
	p.product_key,
	c.customer_key customer_key,
	sd.sls_order_dt order_date,
	sd.sls_ship_dt ship_date,
	sd.sls_due_dt due_date,
	sd.sls_sales sales,
	sd.sls_quantity quantity,
	sd.sls_price price
FROM silver.crm_sales_details sd
LEFT JOIN gold.dim_products p ON sd.sls_prd_key = p.product_number
LEFT JOIN gold.dim_customers c ON sd.sls_cust_id = c.customer_id

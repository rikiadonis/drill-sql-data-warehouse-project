
-- Chceck for duplicate in primary key

SELECT
	COUNT(*),
	id_customer
FROM(
SELECT
	ROW_NUMBER() OVER(ORDER BY cst_create_date DESC) key_customer,
	ci.cst_id id_customer,
	ci.cst_firstname firstname,
	ci.cst_lastname lastname,
	la.cntry country,
	CASE
		WHEN ci.cst_gndr = 'n/a' THEN ISNULL(ca.gen, 'n/a')
		ELSE ci.cst_gndr
	END gender,
	ca.bdate birth_date,
	ci.cst_marital_status marital_status
FROM silver.crm_cust_info ci
LEFT JOIN silver.erp_cust_az12 ca ON ci.cst_number = ca.cid
LEFT JOIN silver.erp_loc_a101 la ON ci.cst_number = la.cid
) t
GROUP BY id_customer
HAVING COUNT(*) > 1



-- Check for duplicate in primary key

SELECT
	prd_id,
	COUNT(*)
FROM
(
SELECT
	ROW_NUMBER() OVER(ORDER BY prd_id) product_key,
	pin.prd_id,
	pin.prd_number,
	pin.prd_cat,
	pin.prd_nm,
	pin.prd_cost,
	pin.prd_line,
	pin.prd_start_dt,
	pin.prd_end_dt,
	cg.cat,
	cg.subcat,
	cg.maintenance
FROM silver.crm_prd_info pin
LEFT JOIN  silver.erp_px_cat_g1v2 cg ON pin.prd_cat = cg.id
) t
GROUP BY prd_id
HAVING COUNT(*) > 1


-- Foreign Key Integrity (Dimension)

SELECT 
	*
FROM gold.fact_sales s
LEFT JOIN gold.dim_customers c ON s.customer_key = c.key_customer
WHERE c.key_customer IS NULL

SELECT 
	*
FROM gold.fact_sales s
LEFT JOIN gold.dim_products p ON s.product_key = p.product_key
WHERE p.product_key IS NULL


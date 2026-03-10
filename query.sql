

-- Q1) Revenue + orders + units by warehouse
SELECT
  warehouse,
  SUM(total) AS revenue,
  COUNT(DISTINCT order_number) AS orders,
  SUM(quantity) AS units,
  AVG(total) AS avg_order_value
FROM sales
GROUP BY warehouse
ORDER BY revenue DESC;


-- Q2) Revenue + orders + AOV + units per order by client type
SELECT
  client_type,
  SUM(total) AS revenue,
  COUNT(DISTINCT order_number) AS orders,
  AVG(total) AS avg_order_value,
  AVG(quantity) AS avg_units_per_order
FROM sales
GROUP BY client_type
ORDER BY revenue DESC;


-- Q3) Product line contribution (revenue + units + avg unit price)
SELECT
  product_line,
  SUM(total) AS revenue,
  SUM(quantity) AS units,
  AVG(unit_price) AS avg_unit_price,
  AVG(total) AS avg_order_value
FROM sales
GROUP BY product_line
ORDER BY revenue DESC;
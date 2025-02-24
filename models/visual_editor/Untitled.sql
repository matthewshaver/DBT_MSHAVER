WITH input_model_1 AS (
  SELECT
    *
  FROM {{ ref('stg_orders') }}
), input_model_2 AS (
  SELECT
    *
  FROM {{ ref('stg_order_items') }}
), join_1 AS (
  SELECT
    *
  FROM input_model_1
  JOIN input_model_2
    ON input_model_1.ORDER_ID = input_model_2.ORDER_ID
), aggregation_1 AS (
  SELECT
    CUSTOMER_ID,
    PRODUCT_ID,
    COUNT(PRODUCT_ID) AS count_PRODUCT_ID
  FROM join_1
  GROUP BY
    CUSTOMER_ID,
    PRODUCT_ID
), order_1 AS (
  SELECT
    *
  FROM aggregation_1
  ORDER BY
    CUSTOMER_ID ASC,
    count_PRODUCT_ID DESC
), untitled_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_sql
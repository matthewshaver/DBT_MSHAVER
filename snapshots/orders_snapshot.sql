snapshots:
  - name: orders_snapshot_timestamp
    relation: source('jaffle_shop', 'orders')
    description:  markdown_string
    config:
      schema: snapshots
      unique_key: 
       - order_id
       - product_id
      strategy: timestamp
      updated_at: updated_at

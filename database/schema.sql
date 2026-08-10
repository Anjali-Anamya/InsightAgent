-- ============================================================
-- InsightAgent Business Database Schema
-- PostgreSQL
-- ============================================================

-- ============================================================
-- 1. REGIONS
-- ============================================================

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL UNIQUE
);


-- ============================================================
-- 2. CUSTOMERS
-- ============================================================

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(150) NOT NULL,
    email VARCHAR(255) UNIQUE,
    region_id INTEGER REFERENCES regions(region_id),
    signup_date DATE NOT NULL,
    customer_segment VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);


-- ============================================================
-- 3. CATEGORIES
-- ============================================================

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);


-- ============================================================
-- 4. PRODUCTS
-- ============================================================

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    category_id INTEGER NOT NULL REFERENCES categories(category_id),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    cost_price NUMERIC(12, 2) NOT NULL CHECK (cost_price >= 0),
    launch_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);


-- ============================================================
-- 5. ORDERS
-- ============================================================

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date TIMESTAMP NOT NULL,
    order_status VARCHAR(30) NOT NULL,
    payment_method VARCHAR(50),
    shipping_region_id INTEGER REFERENCES regions(region_id),
    discount_amount NUMERIC(12, 2) DEFAULT 0
        CHECK (discount_amount >= 0)
);


-- ============================================================
-- 6. ORDER ITEMS
-- ============================================================

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    discount_amount NUMERIC(12, 2) DEFAULT 0
        CHECK (discount_amount >= 0)
);


-- ============================================================
-- 7. MARKETING CAMPAIGNS
-- ============================================================

CREATE TABLE marketing_campaigns (
    campaign_id SERIAL PRIMARY KEY,
    campaign_name VARCHAR(200) NOT NULL,
    campaign_channel VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    budget NUMERIC(14, 2) CHECK (budget >= 0),
    target_region_id INTEGER REFERENCES regions(region_id),
    impressions BIGINT DEFAULT 0 CHECK (impressions >= 0),
    clicks BIGINT DEFAULT 0 CHECK (clicks >= 0),
    conversions INTEGER DEFAULT 0 CHECK (conversions >= 0)
);


-- ============================================================
-- 8. INVENTORY
-- ============================================================

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    region_id INTEGER NOT NULL REFERENCES regions(region_id),
    stock_quantity INTEGER NOT NULL CHECK (stock_quantity >= 0),
    reorder_level INTEGER NOT NULL DEFAULT 10
        CHECK (reorder_level >= 0),
    last_restock_date DATE
);


-- ============================================================
-- 9. RETURNS
-- ============================================================

CREATE TABLE returns (
    return_id BIGSERIAL PRIMARY KEY,
    order_item_id BIGINT NOT NULL REFERENCES order_items(order_item_id),
    return_date DATE NOT NULL,
    return_quantity INTEGER NOT NULL CHECK (return_quantity > 0),
    return_reason VARCHAR(200),
    refund_amount NUMERIC(12, 2) NOT NULL
        CHECK (refund_amount >= 0)
);


-- ============================================================
-- 10. CUSTOMER SUPPORT
-- ============================================================

CREATE TABLE customer_support (
    ticket_id BIGSERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    created_at TIMESTAMP NOT NULL,
    resolved_at TIMESTAMP,
    issue_type VARCHAR(100) NOT NULL,
    priority VARCHAR(30),
    resolution_status VARCHAR(50),
    satisfaction_score INTEGER
        CHECK (satisfaction_score BETWEEN 1 AND 5)
);


-- ============================================================
-- INDEXES
-- ============================================================

CREATE INDEX idx_customers_region
    ON customers(region_id);

CREATE INDEX idx_orders_customer
    ON orders(customer_id);

CREATE INDEX idx_orders_date
    ON orders(order_date);

CREATE INDEX idx_orders_shipping_region
    ON orders(shipping_region_id);

CREATE INDEX idx_order_items_order
    ON order_items(order_id);

CREATE INDEX idx_order_items_product
    ON order_items(product_id);

CREATE INDEX idx_products_category
    ON products(category_id);

CREATE INDEX idx_inventory_product
    ON inventory(product_id);

CREATE INDEX idx_inventory_region
    ON inventory(region_id);

CREATE INDEX idx_returns_order_item
    ON returns(order_item_id);

CREATE INDEX idx_support_customer
    ON customer_support(customer_id);

CREATE INDEX idx_support_created_at
    ON customer_support(created_at);
CREATE SCHEMA IF NOT EXISTS ARCHIVE;

-- Archive for API Products
CREATE TABLE Archive.ARCHIVE_LND_PRODUCTS_API (
    id SERIAL PRIMARY KEY,
    raw_data JSONB NOT NULL,
    loaded_at TIMESTAMP,
    archived_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Archive for API Users (Do it yourself)

-- Archive for CSV Customers
CREATE TABLE Archive.ARCHIVE_LND_CUSTOMERS_CSV (
    id SERIAL PRIMARY KEY,
    customer_key VARCHAR(50),
    gender VARCHAR(20),
    name VARCHAR(255),
    city VARCHAR(100),
    state_code VARCHAR(50),
    state VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100),
    continent VARCHAR(50),
    birthday DATE,
    loaded_at TIMESTAMP,
    archived_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Archive for CSV Products (Do it yourself)

-- Archive for CSV Sales
CREATE TABLE Archive.ARCHIVE_LND_SALES_CSV (
    id SERIAL PRIMARY KEY,
    order_number VARCHAR(100),
    line_item INTEGER,
    order_date DATE,
    delivery_date DATE,
    customer_key VARCHAR(50),
    store_key VARCHAR(50),
    product_key VARCHAR(50),
    quantity INTEGER,
    country_code VARCHAR(10),
    loaded_at TIMESTAMP,
    archived_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Archive for JSON Products
CREATE TABLE Archive.ARCHIVE_LND_PRODUCTS_JSON (
    id SERIAL PRIMARY KEY,
    raw_data JSONB NOT NULL,
    loaded_at TIMESTAMP,
    archived_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Archive for JSON Sales (Do it Yourself)


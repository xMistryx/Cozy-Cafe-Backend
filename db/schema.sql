DROP TABLE IF EXISTS contact_messages;
DROP TABLE IF EXISTS locations;
DROP TABLE IF EXISTS menu_item_milks;
DROP TABLE IF EXISTS milk_alternatives;
DROP TABLE IF EXISTS menu_item_flavors;
DROP TABLE IF EXISTS flavors;
DROP TABLE IF EXISTS menu_items;
DROP TABLE IF EXISTS categories;

CREATE TABLE categories(
    id serial PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT
);

CREATE TABLE menu_items(
    id serial PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    category_id INT REFERENCES categories(id) ON DELETE CASCADE,
    base_price DECIMAL(5,2) NOT NULL,
    available_hot BOOLEAN DEFAULT false,
    available_iced BOOLEAN DEFAULT false,
    image_url TEXT,
    is_available BOOLEAN DEFAULT true
);

CREATE TABLE flavors(
    id serial PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    price_addition DECIMAL(5,2) DEFAULT 0.00,
    is_available BOOLEAN DEFAULT true
);

CREATE TABLE menu_item_flavors(
    id serial PRIMARY KEY,
    menu_item_id INT REFERENCES menu_items(id) ON DELETE CASCADE,
    flavor_id INT REFERENCES flavors(id) ON DELETE CASCADE,
    UNIQUE (menu_item_id, flavor_id)
);

CREATE TABLE milk_alternatives(
    id serial PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    price_addition DECIMAL(5,2) DEFAULT 0.00,
    is_available BOOLEAN DEFAULT true
);

CREATE TABLE menu_item_milks(
    id serial PRIMARY KEY,
    menu_item_id INT REFERENCES menu_items(id) ON DELETE CASCADES,
    milk_alt_id INT REFERENCES milk_alternatives(id) ON DELETE CASCADES,
    UNIQUE (menu_item_id, milk_alt_id)
);

CREATE TABLE locations(
    id serial PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    address TEXT NOT NULL, 
    phone VARCHAR(10) NOT NULL,
    hours JSONB
);

CREATE TABLE contact_messages(
    is serial PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    message TEXT NOT NULL,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
);
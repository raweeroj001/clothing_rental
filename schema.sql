PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS rental_items;
DROP TABLE IF EXISTS rentals;
DROP TABLE IF EXISTS clothes;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS staff;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_name TEXT NOT NULL UNIQUE,
    description TEXT
);
CREATE TABLE suppliers (
    supplier_id INTEGER PRIMARY KEY AUTOINCREMENT,
    supplier_name TEXT NOT NULL UNIQUE,
    contact_phone TEXT,
    address TEXT
);
CREATE TABLE clothes (
    cloth_id INTEGER PRIMARY KEY AUTOINCREMENT,
    cloth_name TEXT NOT NULL,
    size TEXT NOT NULL,
    color TEXT NOT NULL,
    rental_price REAL NOT NULL CHECK(rental_price >= 0),
    stock INTEGER NOT NULL DEFAULT 0 CHECK(stock >= 0),
    category_id INTEGER NOT NULL,
    supplier_id INTEGER NOT NULL,
    image_url TEXT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_name TEXT NOT NULL,
    phone TEXT UNIQUE,
    email TEXT UNIQUE
);
CREATE TABLE staff (
    staff_id INTEGER PRIMARY KEY AUTOINCREMENT,
    staff_name TEXT NOT NULL,
    position TEXT NOT NULL,
    phone TEXT UNIQUE
);
CREATE TABLE rentals (
    rental_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id INTEGER NOT NULL,
    staff_id INTEGER NOT NULL,
    rental_date TEXT NOT NULL,
    return_date TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'Rented',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
);
CREATE TABLE rental_items (
    rental_item_id INTEGER PRIMARY KEY AUTOINCREMENT,
    rental_id INTEGER NOT NULL,
    cloth_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK(quantity > 0),
    rental_price REAL NOT NULL CHECK(rental_price >= 0),
    FOREIGN KEY (rental_id) REFERENCES rentals(rental_id) ON DELETE CASCADE,
    FOREIGN KEY (cloth_id) REFERENCES clothes(cloth_id)
);

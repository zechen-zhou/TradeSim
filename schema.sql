CREATE TABLE users (id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, username TEXT NOT NULL, hash TEXT NOT NULL, cash NUMERIC NOT NULL DEFAULT 10000.00);
CREATE UNIQUE INDEX username ON users (username);
CREATE TABLE transactions (
    id INTEGER,
    activity TEXT,
    stock_symbol TEXT,
    shares INTEGER,
    price NUMERIC,
    total_price NUMERIC,
    year INTEGER,
    month INTEGER,
    day INTEGER,
    hour INTEGER,
    minute INTEGER,
    second INTEGER,
    FOREIGN KEY(id) REFERENCES users(id)
);

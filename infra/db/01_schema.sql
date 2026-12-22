CREATE EXTENSION IF NOT EXISTS btree_gist;

CREATE TABLE tax_rates (
  id SERIAL PRIMARY KEY,
  jurisdiction VARCHAR(100) NOT NULL,
  rate NUMERIC(6,5) NOT NULL CHECK (rate >= 0),
  effective_date DATE NOT NULL
);

CREATE TABLE parks (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  county VARCHAR(100) NOT NULL,
  tax_rate_id INT NOT NULL REFERENCES tax_rates(id)
);

CREATE TABLE sites (
  id SERIAL PRIMARY KEY,
  park_id INT NOT NULL REFERENCES parks(id),
  site_number VARCHAR(20) NOT NULL,
  site_type VARCHAR(20) NOT NULL CHECK (site_type IN ('tent', 'rv', 'cabin')),
  nightly_rate NUMERIC(8,2) NOT NULL CHECK (nightly_rate >= 0),
  UNIQUE (park_id, site_number)
);

CREATE TABLE customers (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  created_at TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE reservations (
  id SERIAL PRIMARY KEY,
  site_id INT NOT NULL REFERENCES sites(id),
  customer_id INT NOT NULL REFERENCES customers(id),
  check_in DATE NOT NULL,
  check_out DATE NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'confirmed' CHECK (status IN ('confirmed', 'cancelled', 'completed')),
  subtotal NUMERIC(10,2) NOT NULL,
  tax_amount NUMERIC(10,2) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT now(),
  CHECK (check_out > check_in),
  EXCLUDE USING gist (site_id WITH =, daterange(check_in, check_out) WITH &&) WHERE (status <> 'cancelled')
);

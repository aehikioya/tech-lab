INSERT INTO tax_rates (jurisdiction, rate, effective_date) VALUES
  ('Suffolk County, NY', 0.08625, '2026-01-01'),
  ('Saratoga County, NY', 0.07000, '2026-01-01');

INSERT INTO parks (name, county, tax_rate_id) VALUES
  ('Pine Hollow State Park', 'Suffolk', 1),
  ('Cedar Ridge State Park', 'Saratoga', 2);

INSERT INTO sites (park_id, site_number, site_type, nightly_rate) VALUES
  (1, 'A1', 'tent', 25.00),
  (1, 'A2', 'tent', 25.00),
  (1, 'R1', 'rv', 45.00),
  (1, 'R2', 'rv', 45.00),
  (1, 'C1', 'cabin', 95.00),
  (2, 'A1', 'tent', 28.00),
  (2, 'A2', 'tent', 28.00),
  (2, 'R1', 'rv', 50.00),
  (2, 'R2', 'rv', 50.00),
  (2, 'C1', 'cabin', 110.00);

INSERT INTO customers (first_name, last_name, email) VALUES
  ('Ava', 'Stone', 'ava@example.com'),
  ('Ben', 'Reyes', 'ben@example.com'),
  ('Cara', 'Singh', 'cara@example.com'),
  ('Dan', 'Okafor', 'dan@example.com');

INSERT INTO reservations (site_id, customer_id, check_in, check_out, status, subtotal, tax_amount)
SELECT s.id, c.id, v.ci, v.co, v.st,
       (v.co - v.ci) * s.nightly_rate,
       ROUND((v.co - v.ci) * s.nightly_rate * t.rate, 2)
FROM (VALUES
  ('Pine Hollow State Park', 'A1', 'ava@example.com', DATE '2027-06-10', DATE '2027-06-13', 'confirmed'),
  ('Pine Hollow State Park', 'R1', 'ben@example.com', DATE '2027-06-11', DATE '2027-06-14', 'confirmed'),
  ('Pine Hollow State Park', 'C1', 'cara@example.com', DATE '2027-07-01', DATE '2027-07-05', 'confirmed'),
  ('Pine Hollow State Park', 'A1', 'ben@example.com', DATE '2027-06-11', DATE '2027-06-12', 'cancelled'),
  ('Cedar Ridge State Park', 'A1', 'dan@example.com', DATE '2027-06-20', DATE '2027-06-22', 'confirmed'),
  ('Cedar Ridge State Park', 'C1', 'ava@example.com', DATE '2027-08-02', DATE '2027-08-05', 'confirmed')
) AS v(park, site, email, ci, co, st)
JOIN parks p ON p.name = v.park
JOIN sites s ON s.park_id = p.id AND s.site_number = v.site
JOIN customers c ON c.email = v.email
JOIN tax_rates t ON t.id = p.tax_rate_id;

-- The currencies we support. minor_units is how many decimal places each one has:
-- 1 AED = 100 fils, but 1 KWD = 1000 fils. Assuming "always 2" is a classic payments bug.
CREATE TABLE currency (
    code        char(3)  PRIMARY KEY CHECK (code ~ '^[A-Z]{3}$'),
    minor_units smallint NOT NULL CHECK (minor_units BETWEEN 0 AND 4)
);

INSERT INTO currency (code, minor_units) VALUES
    ('AED', 2),
    ('USD', 2),
    ('EUR', 2),
    ('KWD', 3);

-- Kilohinta: coffee price-per-kilo helpers by Kahvi Tarjous.
-- Live offers and a free calculator: https://kahvitarjous.com/kahvin-kilohinta/
\echo Use "CREATE EXTENSION kilohinta" to load this file. \quit

CREATE FUNCTION kilohinta(price_eur numeric, grams numeric)
RETURNS numeric
LANGUAGE sql IMMUTABLE STRICT
AS $$
  SELECT CASE WHEN grams <= 0 OR price_eur < 0 THEN NULL
              ELSE price_eur / grams * 1000 END
$$;

COMMENT ON FUNCTION kilohinta(numeric, numeric) IS
  'Price per kilo in EUR from pack price and weight in grams. By Kahvi Tarjous (kahvitarjous.com).';

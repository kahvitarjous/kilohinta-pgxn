# kilohinta (PostgreSQL / PGXN)

Coffee price-per-kilo helpers by [Kahvi Tarjous](https://kahvitarjous.com/kahvin-kilohinta/).

```sql
CREATE EXTENSION kilohinta;
SELECT kilohinta(6.00, 500);  -- 12.00 EUR/kg
```

Live Finnish coffee offers and a free calculator:
https://kahvitarjous.com/kahvin-kilohinta/

MIT licensed.

import pandas as pd
import os
from auxi import prepare_html_texts, load_html_files, get_names, get_price, parse_price, get_ecomerce, get_brand, delete_prices, slice, get_prices, if_prom, get_prom
from datetime import datetime
prepare_html_texts()
files = load_html_files('../data/processed_htmls')

rows = []
for f in files:
    ecomerce = get_ecomerce(f).lower()
    price = None
    pwd = None
    disc = None

    if ecomerce == "disco":
        print("DISCO")
        f_sliced = slice(f, "Precio")
        prom = if_prom(f)
        print("PROMO:", prom)
        if prom:
            prom = get_prom(f)
            print(prom)
        prices_str = get_prices(f_sliced)
        prices_list = [p for p in prices_str.split("/") if p.strip() != ""]
        prices = [parse_price(p) for p in prices_list]
        print(prices)
        pwd, price = min(prices), max(prices)
        if pwd == price: pwd = "None"
        
        try:
            disc = ((price - pwd) / price) * 100
        except Exception:
            disc = None
        if pwd == price: pwd = "None", disc = 0, prom = "False"
        print("discount:", disc)
    elif ecomerce == "coto digital":
        print("COTO")
        f_sliced = slice(f, "Precio sin impuestos nacionales")
        prom = if_prom(f).lower()
        if prom == "true":
            prom = get_prom(f)
            print(prom)
        else:
            print("PROMO: No")
        prices_str = get_prices(f_sliced)
        prices_list = [p for p in prices_str.split("/") if p.strip() != ""]
        prices = [parse_price(p) for p in prices_list]
        pwd, price = min(prices), max(prices)
        if pwd == price: pwd = None
        try:
            disc = ((price - pwd) / price) * 100
        except Exception:
            disc = None
        print("discount:", disc)
    brand = get_brand(f)
    name = get_names(f)

    rows.append({
        "name": name,
        "price": price,
        "pwd": pwd,
        "discount": disc,
        "ecomerce": ecomerce,
        "brand": brand,
        "prom": prom
    })

out_path = os.path.join("..", "data", "output", "prices.csv")

if rows:
    df = pd.DataFrame(rows)
else:
    df = pd.DataFrame(columns=["name", "price", "pwd", "discount", "ecomerce", "brand"])

df['datefield'] = pd.to_datetime(datetime.now().date())

# Asegura que la carpeta de salida exista
os.makedirs(os.path.dirname(out_path), exist_ok=True)

# Guarda el CSV
df.to_csv(out_path, index=False)
print(f"CSV guardado en: {out_path}")


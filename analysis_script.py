# analysis_script.py
# Reproduce the Pandas analysis and charts
import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv("sales_data.csv", parse_dates=["order_date"])
# Profit margin by category
cat = df.groupby("category").agg(total_revenue=("revenue","sum"), total_profit=("profit","sum"))
cat["profit_margin_pct"] = 100*cat["total_profit"]/cat["total_revenue"]
print(cat.sort_values("profit_margin_pct", ascending=False))

# Correlation inventory_days vs profit_margin (product level)
prod = df.groupby(["product_id","product_name"]).agg(avg_inventory_days=("inventory_days","mean"),
                                                     total_revenue=("revenue","sum"),
                                                     total_profit=("profit","sum"))
prod = prod[prod["total_revenue"]>0].copy()
prod["profit_margin_pct"] = 100*prod["total_profit"]/prod["total_revenue"]
print("Correlation (inventory_days vs profit_margin):", prod["avg_inventory_days"].corr(prod["profit_margin_pct"]))

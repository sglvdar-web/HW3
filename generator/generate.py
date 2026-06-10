import csv
import random
import os
import sys
NUM_ROWS = 50
COLUMNS = ["PRODUCT_NAME", "PRICE", "QUANTITY", "CATEGORY"]
def generate_row():
    return {
        "PRODUCT_NAME": random.choice(["Mango", "Mozzarella", "Dragon fruit", "Bagel", "Cottage Cheese", "Croissant", "Greek yogurt", "Iced coffee", "Juice", "Lemonade"]),
        "PRICE": round(random.uniform(0.5, 50.0), 2),
        "QUANTITY": random.randint(1, 200),
        "CATEGORY": random.choice(["Fruits", "Dairy", "Bakery", "Drinks"]),
    }
OUTPUT_DIR = sys.argv[1] if len(sys.argv) > 1 else "/data"
OUTPUT_FILE = os.path.join(OUTPUT_DIR, "data.csv")
os.makedirs(OUTPUT_DIR, exist_ok=True)
rows = [generate_row() for _ in range(NUM_ROWS)]
with open(OUTPUT_FILE, "w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(f, fieldnames=COLUMNS)
    writer.writeheader()
    writer.writerows(rows)

# Small Store Inventory System

A web app for a small store (sari-sari store) to add products, track stock, record sales and see low-stock alerts.

**Live app:** https://mystoreinventory.github.io/inventory-system/

## Features

- Add, edit and delete products
- Sell or restock with one tap
- Low-stock and out-of-stock alerts
- Today's sales total and stock value
- Search, filter and sort products
- Stock movement history
- CSV export (copy to Excel or Google Sheets)
- Light and dark theme

## Project details

| Item | Details |
|------|---------|
| Source code | `index.html` (HTML, CSS and JavaScript in one file) |
| IDE | Visual Studio Code is recommended. The project is plain HTML, CSS and JavaScript, so any code editor works. GitHub's built-in web editor also works on a phone. |
| Flowchart | See below (`Small_Store_Inventory_Flowchart.png`) |
| Database (MySQL) | MySQL design in `small_store_inventory.sql`. For phones and free online MySQL services, use `small_store_inventory_iphone.sql`. |
| Storage | The app saves data in the browser's built-in storage (`localStorage`, key `inventory_v1`). Data stays on the device and browser that was used. |
| Desktop and mobile | Runs in any modern web browser. The layout adjusts to the screen size, so it works on phones, tablets and computers. |
| Data platform | Hosted on GitHub Pages. Product data is held in the user's browser storage. |

## Flowchart

![Flowchart](Small_Store_Inventory_Flowchart.png)

## Database (MySQL)

The app currently saves data in the browser. To share one inventory across many devices, the data can move to a MySQL database behind a small backend (for example PHP or Node.js). GitHub Pages cannot run a backend, so a different host would be needed.

The MySQL files create two tables:

- `products`: code, name, category, price, qty, reorder_level
- `stock_movements`: product_code, change_qty, note, amount, created_at

**On a computer:** import `small_store_inventory.sql` with MySQL Workbench, XAMPP or phpMyAdmin.

**On a phone:** open phpMyAdmin from a free online MySQL service, go to the SQL tab, paste the contents of `small_store_inventory_iphone.sql` and run it.

## Files in this repository

- `index.html`: the app
- `Small_Store_Inventory_Flowchart.png`: flowchart
- `small_store_inventory.sql`: MySQL file for a computer
- `small_store_inventory_iphone.sql`: MySQL file for phpMyAdmin on a phone
- `Small_Store_Inventory_Documentation.pdf`: full project documentation

## How to use

1. Open the live app link above in any browser.
2. Add your products, or tap "Add sample products" to try it.
3. Use Sell, +1, Set, Edit and Delete on each product.
4. Your data is saved automatically on that device.

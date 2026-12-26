# Gelo's Takoyaki

A small, responsive point-of-sale demo for a takoyaki shop. Browse the menu,
build an order, apply discounts, take a demo payment, and print a receipt.

## Preview

| Menu | Order |
| --- | --- |
| ![POS menu](assets/screenshots/menu.png) | ![POS with an order](assets/screenshots/order.png) |

## Run the web POS

Requires Python 3 for the local web server:

```sh
./test_web.sh
cd web
python3 -m http.server 8000
```

Open [http://localhost:8000](http://localhost:8000). The menu includes
category filters and search. Completed orders are stored in this browser's
local storage; stock levels reset when the page reloads.

## Run the Java console app

Requires Java 11 or newer:

```sh
./test_java.sh
./run.sh
```

## What's included

- Menu search, categories, and stock indicators
- Order quantities, discounts, and receipt printing
- Responsive layout for desktop and mobile
- A separate Java console ordering app

## Project layout

```text
assets/screenshots/   README preview images
java/                 Java console app
web/                  Static web POS (HTML, CSS, JavaScript)
run.sh                Compile and launch the Java app
test_web.sh           Check required web app files
test_java.sh          Check Java order totals and stock updates
```

## Demo limitations

This is a front-end demo, not a production POS: it has no server, shared
inventory, user accounts, backups, or live payment processing. Card and GCash
choices do not charge a real payment method. Use a backend and a payment
provider before handling real orders or customer data.

## License

MIT

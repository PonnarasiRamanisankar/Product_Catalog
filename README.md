# Product Catalog Flutter App

A Flutter app showcasing a **shoe catalog** with shopping cart functionality using **BLoC state management**.

---
# Product Catalog Flutter App

The **Product Catalog Flutter App** is a cross-platform application built with **Flutter** that allows users to explore a variety of shoes in a curated catalog.

It features a **searchable product list** and detailed **product pages** for each item, providing information such as price, description, and images.

Users can view products in **grid or list views**, switch between layouts, and enjoy a smooth browsing experience.

The app includes a **shopping cart** where users can add or remove items, manage quantities, and view the total price.

Cart updates are reflected in real-time with a **cart badge** showing the total number of items.

The app uses **BLoC (Business Logic Component) pattern** for state management, separating UI and business logic for clean code architecture.

Products can be added to the cart from both the catalog and individual product detail pages.

The **checkout page** allows users to review their selected items, adjust quantities, and simulate payment.

A loading indicator is displayed during payment, followed by a **success dialog** confirming the transaction.

After a successful checkout, the cart is automatically cleared, maintaining a consistent user experience.

The project demonstrates Flutter capabilities across **Android, iOS, web, and desktop platforms**.

It utilizes packages such as `flutter_bloc` for state management, `equatable` for value equality, and `badges` for cart notification badges.

The UI is designed for responsiveness, supporting multiple screen sizes and orientations.

The app emphasizes **user-friendly design**, clear navigation, and real-time interactivity.

Developers can extend the app by adding more products, integrating backend services, or implementing real payment gateways.

This project is ideal for learning **Flutter app development**, **state management**, and **e-commerce features**.

It provides a hands-on example of a small-scale shopping application with fully functional cart and checkout flows.

**Author:** Ponnarasi Ramanisankar
**GitHub:** [https://github.com/PonnarasiRamanisankar](https://github.com/PonnarasiRamanisankar)

## Features

* Browse products in **grid or list view**
* **Search products** by name
* **Add/remove products** from the cart
* **Cart badge** showing total quantity
* Product detail page with description
* **Checkout page** with total price and simulated payment
* **Clear cart** after checkout

---

## Getting Started

### Prerequisites

* [Flutter SDK](https://flutter.dev/docs/get-started/install)
* VS Code or Android Studio

### Install Dependencies

```bash
flutter pub get
```

### Run App

```bash
flutter run
```

For web:

```bash
flutter run -d chrome
```

---

## Packages Used

* `flutter_bloc` — State management
* `equatable` — Object equality
* `badges` — Cart badge display

---

## Usage

1. Browse or search products.
2. Tap a product to see details.
3. Add to cart from product or detail page.
4. Open cart to modify quantities.
5. Proceed to payment to simulate checkout.

---

**Ponnarasi Ramanisankar**
[GitHub](https://github.com/PonnarasiRamanisankar)

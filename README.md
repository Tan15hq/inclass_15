# inventory_management

A new Flutter project.





# 📦 Inventory Management App (In-Class Activity #15)

A Flutter + Firebase Firestore app that manages inventory items with full **CRUD (Create, Read, Update, Delete)** functionality and **real-time synchronization**.

---

## 🧩 Overview

This app allows users to:
- Add, edit, and delete inventory items.
- View live updates via Firestore real-time streams.
- Filter and search inventory dynamically.
- Visualize inventory statistics (total items, total value, and out-of-stock list).

All data is stored in the **Firebase Firestore** database and updates instantly on all connected clients.

---

## 🚀 Enhanced Features Implemented

### ✅ 1. **Advanced Search & Filtering**
- A **search bar** filters items by name in real time.
- A **category dropdown** filters items by category (e.g., Electronics, Food, Stationery, Other).
- Both filters work together dynamically and instantly reflect Firestore data updates.

### ✅ 2. **Data Insights Dashboard**
- A separate dashboard screen shows:
  - **Total number of items**
  - **Total inventory value (sum of quantity × price)**
  - **List of out-of-stock items**
- Updates automatically whenever Firestore data changes.

---

## 🏗️ Architecture Overview



## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

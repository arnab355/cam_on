# CamOn — Camera Asset & Inventory Intelligence Platform 

A modern, real-time cross-platform mobile inventory management and rental tracking system built with **Flutter**, **Dart**, and **Firebase**. The platform handles secure asset cataloging and infrastructure monitoring with a dynamic backend tracking sync.

---

## Technical Highlights & Features

* Role-Based Access Control (RBAC): Architected an authentication gateway that splits user traffic dynamically based on cloud database permissions.
  * Admin Hub: Access to active hardware fleet status cards, real-time inventory alerts, system metric tracks, and stock modifications.
  * Customer Catalog: A secure, view-only rental interface displaying device categorization and real-time item availability badges.
* Real-Time Database Streaming: Leveraged reactive asynchronous streams (`StreamBuilder`) connected directly to **Cloud Firestore** to deliver instant UI updates without needing manual page refreshes.
* Robust Authentication Lifecycle: Integrated **Firebase Authentication** to monitor active session state persistence across application hot restarts and deep memory clearances.
* Decoupled Architecture: Engineered custom data abstraction models mapping raw asynchronous cloud JSON payloads safely into structured, type-safe Dart entities.

---

## Tech Stack & Tooling

* Framework: Flutter (Mobile UI Layouts)
* Language: Dart 
* Backend as a Service (BaaS): Firebase Core
* Authentication Engine: Firebase Auth
* Cloud Database: Cloud Firestore 

---

## Architecture Overview

```text
lib/
├── camera_model.dart       # JSON Parser Blueprint mapping Firestore payloads
├── main.dart               # App entrypoint & asynchronous AuthGate lifecycle rule
├── login_screen.dart       # Core login engine with automatic customer profile generation
├── main_navigator.dart     # Navigation wrapper for administrative viewports
├── dashboard_screen.dart   # Live-streaming Admin Control Center for active asset fleets
└── customer_screen.dart    # Restricted, view-only real-time client rental catalog

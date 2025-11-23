# Tour Management System

A comprehensive platform designed to streamline the **planning**, **booking**, and **management** of travel experiences. This repository serves as a showcase of the project's **MySQL database implementation**, including the full SQL export, ERD and Logical Model. The **planning**, **booking**, and **management** of travel experiences — from ready-made tour packages to fully customized itineraries.

---

## How to check the SQL File in MySQL Workbench

1. Open **MySQL Workbench**.
2. Go to the top menu: **Server → Data Import**.
3. Select **“Import from Self-Contained File”**.
4. Choose your `.sql` export file.
5. Under **Default Target Schema**, select or create your schema (e.g., `new_db`).
6. Scroll down — the **Import** button may be hidden behind the Output tab.

   - If you don't see the button, **shrink or minimize the Output panel** at the bottom.

7. Click **Start Import**.

- [Tour Management System](#tour-management-system)
  - [How to check the SQL File in MySQL Workbench](#how-to-check-the-sql-file-in-mysql-workbench)
  - [🚀 Overview](#-overview)
  - [🔐 Authentication](#-authentication)
    - [**Login \& Signup**](#login--signup)
    - [**User Account Capabilities**](#user-account-capabilities)
  - [🧳 Tour Packages](#-tour-packages)
    - [**Pre-made Packages**](#pre-made-packages)
  - [🛠️ Custom Packages](#️-custom-packages)
  - [💳 Payment Management](#-payment-management)
    - [**Quick Pay**](#quick-pay)
    - [**Later Pay**](#later-pay)
    - [**Refund Policy**](#refund-policy)
    - [🗺️ Trip Planning Requests](#️-trip-planning-requests)
  - [🗄️ Database Structure](#️-database-structure)
    - [📍 Locations](#-locations)
    - [🏙️ Cities](#️-cities)
    - [🤝 Partner Accounts](#-partner-accounts)
    - [🧭 Tour Packages](#-tour-packages-1)
    - [🏨 Hotels \& Restaurants](#-hotels--restaurants)
    - [👤 User Accounts](#-user-accounts)
    - [📝 Plan Requests](#-plan-requests)
    - [✏️ Customized Packages](#️-customized-packages)
    - [📦 Business Statement](#-business-statement)
  - [🧩 Entity Relationship Diagrams (MySQL)](#-entity-relationship-diagrams-mysql)
    - [📊 ERD](#-erd)
    - [🗃️ Logical Modelling](#️-logical-modelling)
    - [📘 License](#-license)

## 🚀 Overview

The **Tour Management System** modernizes travel planning by offering:

- Flexible booking options (pre-made or custom).
- Automated interactions between users, partners, and system services.
- Integrated payment and booking management.
- Private, personalized tour experiences.

Whether you're booking a standard package or crafting your own journey, the system ensures a **smooth and intuitive travel planning experience**.

---

## 🔐 Authentication

### **Login & Signup**

- Guest accounts are automatically created when the system goes online.
- Guests may log in or sign up for a permanent user account.

### **User Account Capabilities**

- Book pre-made tour packages.
- Create and submit custom trip plans.
- Upload packages, hotels, and transportation options.
- Manage pricing for hotels, transport, and packages.

> By default all trips are always private.

---

## 🧳 Tour Packages

### **Pre-made Packages**

Users simply choose:

- Pickup location
- Departure date
- Adults, children, and room count

The system calculates availability and pricing automatically.

---

## 🛠️ Custom Packages

Users can build their own tour from scratch:

- Select departure city, destination, dates, and duration.
- Create an itinerary with locations, hotels, restaurants, and stop durations.
- Registered entities (hotels/restaurants/locations) are booked automatically.
- Unregistered places require the user to manage booking/payment manually.

Users must specify:

- Reach time
- Leaving time
- Custom stops and activities

---

## 💳 Payment Management

Two payment modes:

### **Quick Pay**

- Pay immediately when booking.

### **Later Pay**

- Pay three days before departure.
- Failure to pay results in automatic cancellation.

### **Refund Policy**

- Cancellations **3+ days before departure** → _Full refund_
- Cancellations **within 3 days** → _50% deduction_

All booking confirmations are emailed to users.

---

### 🗺️ Trip Planning Requests

Users may request assistance planning a trip.

- Employees prepare itineraries.
- Details are emailed directly to the user.

---

## 🗄️ Database Structure

The system's data model is designed for scalability, flexibility, and accuracy.

### 📍 Locations

- Each location includes: ID, name, description, accessibility, address.
- Belongs to exactly **one category**.
- Can host multiple activities.
- Will be managed by employees

### 🏙️ Cities

- Contains city ID and name.
- Each city includes multiple locations.

### 🤝 Partner Accounts

Partners can manage their:

- Transportation
- Hotels
- Restaurants
- Tour packages

Each partner may add multiple instances of each entity.

### 🧭 Tour Packages

Attributes include:

- Destination
- Description
- Price
- Availability & Capacity
- Duration
- Category
- Status
- Included facilities
- Available transportation

### 🏨 Hotels & Restaurants

**Hotels:**

- ID, name, nightly price.

**Restaurants:**

- ID, name, menu & pricing, contact, type, status.

### 👤 User Accounts

Contains:

- User ID, name, password, email, address, contact.

Users can:

- Book pre-made or custom packages.
- Submit trip planning requests.
- Manage bookings and itineraries.

### 📝 Plan Requests

Includes:

- Destination
- Pickup location
- Duration
- Room, adult, child quotas
- Departure date

Employees prepare plans and send to users.

### ✏️ Customized Packages

Users can create packages with:

- Destination ID
- Departure date & time
- Duration
- Adult & child quotas and pricing

May include:

- Hotels
- Restaurants
- Locations
- Unknown/custom destinations
- Additional facilities and transportation

---

### 📦 Business Statement

The system is designed to support tourism businesses by:

- Automating bookings
- Centralizing partner services
- Streamlining communication
- Supporting both structured and flexible travel planning

---

## 🧩 Entity Relationship Diagrams (MySQL)

This project is implemented using **MySQL**, with a structured relational design. Below are reserved sections for adding ERDs.

### 📊 ERD

![alt text](ERD.png)

### 🗃️ Logical Modelling

![alt text](Logical-DB.png)

---

### 📘 License

Proprietary License

Copyright © 2025 Muhammad Fardeen Dar

This software is proprietary and confidential.  
You may download and use this software for educational and demonstration purposes only.  
Reproduction, distribution, or modification without explicit permission is prohibited.

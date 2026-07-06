# Gourmet Haven - Food Delivery Web Application

Gourmet Haven is a comprehensive, dynamic Java JSP and Servlet-based web application designed for online food ordering and delivery management. It provides a seamless experience for customers to browse restaurants, manage shopping carts, place orders, and write reviews, while offering administrators a dashboard to track orders and update delivery status.

---

## 🚀 Features

### Customer Features
- **User Authentication**: Secure registration, login, and logout modules.
- **Restaurant Directory**: Browse active restaurants, search by name, or view ratings and cuisine types.
- **Menu Management**: Dynamic menu loading with real-time price updates and item availability check.
- **Shopping Cart**: Fully functional cart system (add, update quantities, remove items, clear cart) using HTTP sessions.
- **Checkout & Orders**: Place orders with custom delivery addresses, choose payment methods, and view complete order history with breakdown details.
- **Ratings & Reviews**: Rate restaurants out of 5 stars and leave written comments.
- **Profile Management**: View and update profile details and delivery address.

### Admin Features
- **Dashboard**: Track total sales, total orders, and user count.
- **Order Control**: View all customer orders and update status (e.g., Pending, Delivering, Delivered).

---

## 🛠️ Tech Stack

- **Frontend**: JSP (JavaServer Pages), HTML5, CSS3 (Custom Styles), JavaScript
- **Backend**: Java Servlets (Jakarta EE 10 / Tomcat 10.1 compatible)
- **Database**: MySQL / MariaDB (relational DB)
- **Connector**: JDBC via MySQL Connector/J

---

## 📂 Project Structure

```
food/
├── src/main/java/com/food/
│   ├── dao/             # Data Access Object Interfaces (User, Restaurant, Menu, Order, etc.)
│   ├── daoimpl/         # JDBC Database Implementations of DAO interfaces
│   ├── model/           # Model JavaBeans representing DB entities (User, Menu, Cart, etc.)
│   ├── servlet/         # Controller Servlets handling HTTP requests
│   └── util/            # Utility classes (Database Connection management)
├── src/main/webapp/
│   ├── WEB-INF/         # web.xml Deployment Descriptor and libraries
│   ├── images/          # Images for restaurants and menu items
│   ├── style.css        # Core stylesheets for the application
│   └── *.jsp            # User Interface view pages
└── README.md            # Project documentation
```

---

## ⚙️ Setup and Installation

### Prerequisites
- **JDK 11 or higher**
- **Apache Tomcat 10.1.x** (compatible with `jakarta.servlet`)
- **MySQL / MariaDB Server**

### 1. Database Configuration
1. Open your MySQL/MariaDB terminal and create the schema:
   ```sql
   CREATE DATABASE fooddelivery;
   ```
2. Run the table creation and sample data scripts. (You can import the schema from the project database dump).
3. Update your database configuration (host, port, username, password) in:
   `src/main/java/com/food/util/DBConnection.java`

### 2. Deployment
1. Compile the Java files to class files.
2. Package the contents of `src/main/webapp` and place them into Tomcat's `webapps/food` directory.
3. Place the compiled classes into `webapps/food/WEB-INF/classes`.

### 3. Running the Server
1. Start the Tomcat server.
2. Access the application in your browser:
   ```
   http://localhost:8080/food/
   ```

---

## 👤 Default Accounts

- **Admin Account**: 
  - Username: `admin`
  - Password: `admin123`
- **Customer Account**: 
  - Username: `dhanush`
  - Password: `dhanush123`

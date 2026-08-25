<h1 align="center">📦 ProductMangement</h1>

<p align="center">
  A desktop <strong>product-management & user-login system</strong> built with <strong>Java Swing + JDBC + MySQL</strong>.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Java-8+-f89820?labelColor=555555&style=flat-square&logo=openjdk&logoColor=white" alt="Java 8+">
  <img src="https://img.shields.io/badge/IDE-IntelliJ%20IDEA-946beb?labelColor=555555&style=flat-square&logo=intellijidea&logoColor=white" alt="IntelliJ IDEA">
  <img src="https://img.shields.io/badge/MySQL-8.0+-00758f?labelColor=555555&style=flat-square&logo=mysql&logoColor=white" alt="MySQL 8.0+">
  <img src="https://img.shields.io/badge/UI-Swing-4B8BF4" alt="Swing"/>
  <img src="https://img.shields.io/badge/Data-JDBC-brightgreen" alt="JDBC"/>
  <img src="https://img.shields.io/badge/License-MIT-lightgrey" alt="License MIT"/>
  <img src="https://img.shields.io/badge/release-v1.0-blue" alt="Release v1.0"/>
</p>

<p align="center">
  <a href="#installation">Installation</a> ·
  <a href="#what-is-it">What is it?</a> ·
  <a href="#features">Features</a> ·
  <a href="#tech-stack">Tech Stack</a> ·
  <a href="#project-structure">Project Structure</a> ·
  <a href="#database">Database</a> ·
  <a href="#default-accounts">Default Accounts</a> ·
  <a href="#notes">Notes</a> ·
  <a href="#license">License</a>
</p>

<p align="center">
  <a href="README.md">中文</a> · <strong>English</strong>
</p>

---

<a id="installation"></a>
## 🚀 Installation

### Prerequisites
- **JDK 8 or newer**
- **MySQL 8.0 or newer**
- **MySQL Connector/J 8.0.24** jar ([download](https://repo1.maven.org/maven2/mysql/mysql-connector-java/8.0.24/mysql-connector-java-8.0.24.jar))
- A graphical environment (Swing desktop app)

### Steps

**1. Get the code**
```bash
git clone https://github.com/Je-taimais/ProductMangement.git
cd ProductMangement
```

**2. Prepare the database**

> ⚠️ The SQL file has **no** `CREATE DATABASE`/`USE`. First create a database literally named **`最简小系统`**, then import.

```sql
CREATE DATABASE `最简小系统` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `最简小系统`;
SOURCE database/最简小系统.sql;
```

**3. Configure the database connection**

Edit `src/dao/DBUtils.java`:

```java
String url = "jdbc:mysql://localhost:3306/最简小系统";
Connection connection = DriverManager.getConnection(url, "root", "root");
```

Change these to match your own MySQL username / password / database name if different.

**4. Add the JDBC driver**

Put the downloaded jar into `lib/`:
```
lib/mysql-connector-java-8.0.24.jar
```

**5. Compile & run** (IntelliJ IDEA is recommended)

- **IntelliJ IDEA**: open the folder, add the jar to Libraries, and run `gui.LoginFrame`.
- **Command line** (from project root):

```bash
# Windows
javac -cp "lib/mysql-connector-java-8.0.24.jar" -d out src/dao/*.java src/daoimpl/*.java src/entity/*.java src/gui/*.java
java -cp "out;lib/mysql-connector-java-8.0.24.jar" gui.LoginFrame

# Linux / macOS
javac -cp "lib/mysql-connector-java-8.0.24.jar" -d out src/dao/*.java src/daoimpl/*.java src/entity/*.java src/gui/*.java
java -cp "out:lib/mysql-connector-java-8.0.24.jar" gui.LoginFrame
```

---

<a id="what-is-it"></a>
## 🎬 What is it?

ProductMangement is a desktop **product-management & user-login system** built for practicing core Java (Swing / JDBC / layered architecture). It includes:

- **User module**: register, delete account, login.
- **Product module**: add products, delete products, query by type, with results shown in a table.

The project follows a classic layered structure (`gui` view + `dao` / `daoimpl` data-access + `entity`), connects to MySQL directly via JDBC, and builds its UI with hand-coded Swing — no web server or third-party framework required, so it runs locally out of the box.

---

<a id="problem-it-solves"></a>
## 🎯 Problem It Solves

In everyday study or small systems, product information is often scattered across Excel / notes, making it hard to manage, count, and query consistently. This project unifies "user login" and "product CRUD" into one desktop program:

- **For users:** a single entry point for registering, logging in, and maintaining products — no more messy manual bookkeeping.
- **For learners:** a clean, readable Swing + JDBC example suitable for coursework / beginners.

---

<a id="features"></a>
## ✨ Features

### User (Login window)
- Register (writes to the `users` table)
- Delete account
- Login (validates username & password against the `users` table)

### Product (Main window, after login)
- Add product (writes to `products`: id / name / price / num / type)
- Delete product (by `id`)
- Query by type (filter by `type`, results shown in a `JTable`)

---

<a id="tech-stack"></a>
## 🧱 Tech Stack

| Layer | Technology |
| --- | --- |
| Language | Java 8+ (Swing) |
| UI | Java Swing (hand-coded, no GUI builder) |
| Data Access | JDBC (raw `PreparedStatement`) |
| Database | MySQL 8.0+ (dump from MySQL 9.2, uses `utf8mb4`) |
| Driver | MySQL Connector/J **8.0.24** |
| Architecture | Three-tier: `gui` / `dao`(+`daoimpl`) / `entity` |

---

<a id="project-structure"></a>
## 📂 Project Structure

```
ProductMangement/
├── src/
│   ├── dao/            # Data-access interfaces & JDBC utility (DBUtils)
│   ├── daoimpl/        # DAO implementations (ProductDaoImpl / UserDaoImpl)
│   ├── entity/         # Entity classes (Product / User)
│   └── gui/            # Swing UI layer (LoginFrame / ProductFrame / ProductTableFrame ...)
├── database/
│   └── 最简小系统.sql   # Database script (schema & sample data)
├── lib/                # MySQL Connector/J jar (add it yourself)
├── ProductMangement.iml # IntelliJ module file
├── .gitignore
├── LICENSE
├── README.md
└── README_EN.md
```

---

<a id="database"></a>
## 🗄️ Database

The script `database/最简小系统.sql` contains 3 tables:

| Table | Description |
| --- | --- |
| `customers` | Customers (id, name, birthday) — included for extension practice |
| `products` | Products (id, name, price, num, type) — read/written by the app |
| `users` | Users (id, name, password) — read/written for login / register |

> The app mainly uses `products` and `users`; `customers` is imported along with the script and can be used for further practice.

---

<a id="default-accounts"></a>
## 🔑 Default Accounts

> Passwords are stored in plaintext (for learning / coursework only — do not use in production).

| Username | Password | Note |
| --- | --- | --- |
| `lzk` | `123456` | Sample user from the script |
| `zhangsan` | `123456` | Sample user from the script |
| `小王` | `123456` | Sample user from the script |

You can also click "注册" (Register) on the login window to create a new user.

---

<a id="notes"></a>
## ⚠️ Notes

- **The DB name is Chinese `最简小系统`**: keep it exactly identical in both the `CREATE DATABASE` and the JDBC URL.
- **Default credentials**: `DBUtils` hardcodes `root / root`; change it for any real deployment.
- **Plaintext passwords**: this is a sample project; passwords are not encrypted and meant for learning only.
- **Driver jar is not in the repo**: download it yourself and place it in `lib/` as described in Installation.

---

<a id="license"></a>
## 📄 License

This project is released under the [MIT License](LICENSE). You are free to use, copy, modify, and redistribute it, provided the copyright notice and permission notice are included.

---

<div align="center">Made with ❤️ by <a href="https://github.com/Je-taimais">Je-taimais</a> · <a href="README.md">中文</a></div>

<h1 align="center">📦 ProductMangement · 商品管理系统</h1>

<p align="center">
  一个基于 <strong>Java Swing + JDBC + MySQL</strong> 的桌面端商品管理与用户登录系统。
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
  <a href="#installation">安装</a> ·
  <a href="#what-is-it">项目简介</a> ·
  <a href="#features">功能特性</a> ·
  <a href="#tech-stack">技术栈</a> ·
  <a href="#project-structure">项目结构</a> ·
  <a href="#database">数据库</a> ·
  <a href="#default-accounts">默认账号</a> ·
  <a href="#notes">注意事项</a> ·
  <a href="#license">许可证</a>
</p>

<p align="center">
  <strong>中文</strong> · <a href="README_EN.md">English</a>
</p>

---

<a id="installation"></a>
## 🚀 安装

### 环境要求
- **JDK 8 及以上**
- **MySQL 8.0 及以上**
- **MySQL Connector/J 8.0.24** 驱动 jar（[下载](https://repo1.maven.org/maven2/mysql/mysql-connector-java/8.0.24/mysql-connector-java-8.0.24.jar)）
- 图形化运行环境（Swing 桌面程序）

### 步骤

**1. 获取代码**
```bash
git clone https://github.com/Je-taimais/ProductMangement.git
cd ProductMangement
```

**2. 准备数据库**

> ⚠️ SQL 文件中**没有** `CREATE DATABASE` / `USE` 语句。请先手动创建一个名为 **`最简小系统`** 的数据库，再导入。

```sql
CREATE DATABASE `最简小系统` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `最简小系统`;
SOURCE database/最简小系统.sql;
```

**3. 配置数据库连接**

编辑 `src/dao/DBUtils.java`：

```java
String url = "jdbc:mysql://localhost:3306/最简小系统";
Connection connection = DriverManager.getConnection(url, "root", "root");
```

如用户名 / 密码 / 数据库名不同，请自行修改。

**4. 添加 JDBC 驱动**

将下载的 jar 放入 `lib/` 目录：
```
lib/mysql-connector-java-8.0.24.jar
```

**5. 编译并运行**（推荐直接使用 IntelliJ IDEA）

- **IntelliJ IDEA**：打开项目文件夹，将 jar 加入 Libraries，运行 `gui.LoginFrame` 的 `main` 方法。
- **命令行**（在项目根目录执行）：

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
## 🎬 项目简介

ProductMangement 是一个用于**练习 Java 基础（Swing / JDBC / 分层结构）** 的桌面端商品管理系统。它包含：

- **用户模块**：注册、注销、登录。
- **商品模块**：新增商品、删除商品、按类型查询商品，并以表格形式展示结果。

项目采用经典的分层结构（`gui` 表现层 + `dao` / `daoimpl` 数据访问层 + `entity` 实体层），通过 JDBC 直连 MySQL，界面使用纯手写 Swing 实现，无需 Web 服务器或第三方框架，开箱即可在本地运行。

---

<a id="problem-it-solves"></a>
## 🎯 解决的问题

在日常学习或小系统中，商品信息往往散落在 Excel / 记事本中，难以统一管理、统计与查询。本项目把"用户登录"与"商品增删查"整合进同一个桌面程序：

- **对使用者**：提供统一入口完成注册、登录与商品维护，避免手工记账的混乱。
- **对学习者**：提供了一个结构清晰、可读性高的 Swing + JDBC 示例，适合课程作业 / 入门练习。

---

<a id="features"></a>
## ✨ 功能特性

### 用户（登录界面）
- 注册（写入 `users` 表）
- 注销（删除账户）
- 登录（校验 `users` 表中的用户名与密码）

### 商品（主界面，登录后进入）
- 新增商品（写入 `products` 表：标识 / 名称 / 价格 / 数量 / 类型）
- 删除商品（按标识 `id` 删除）
- 按类型查询（按 `type` 过滤，结果以 `JTable` 表格展示）

---

<a id="tech-stack"></a>
## 🧱 技术栈

| 层级 | 技术 |
| --- | --- |
| 语言 | Java 8+（Swing） |
| 界面 | Java Swing（纯手写，无 GUI 构建器） |
| 数据访问 | JDBC（原生 `PreparedStatement`） |
| 数据库 | MySQL 8.0+（脚本来自 MySQL 9.2 导出，使用 `utf8mb4`） |
| 驱动 | MySQL Connector/J **8.0.24** |
| 架构 | 三层：`gui` / `dao`(+`daoimpl`) / `entity` |

---

<a id="project-structure"></a>
## 📂 项目结构

```
ProductMangement/
├── src/
│   ├── dao/            # 数据访问接口与 JDBC 工具（DBUtils）
│   ├── daoimpl/        # DAO 实现（ProductDaoImpl / UserDaoImpl）
│   ├── entity/         # 实体类（Product / User）
│   └── gui/            # Swing 界面层（LoginFrame / ProductFrame / ProductTableFrame ...）
├── database/
│   └── 最简小系统.sql   # 数据库脚本（表结构与示例数据）
├── lib/                # MySQL Connector/J jar（需自行放入）
├── ProductMangement.iml # IntelliJ 模块文件
├── .gitignore
├── LICENSE
├── README.md
└── README_EN.md
```

---

<a id="database"></a>
## 🗄️ 数据库

脚本 `database/最简小系统.sql` 包含 3 张表：

| 表名 | 说明 |
| --- | --- |
| `customers` | 客户表（id, name, birthday）— 脚本内置，供练习扩展使用 |
| `products` | 商品表（id, name, price, num, type）— 程序读写 |
| `users` | 用户表（id, name, password）— 登录 / 注册读写 |

> 程序主要使用 `products` 与 `users` 两张表；`customers` 已随脚本一并导入，可作为扩展练习。

---

<a id="default-accounts"></a>
## 🔑 默认账号

> 密码以明文存储（仅用于学习 / 课程作业，请勿用于生产环境）。

| 用户名 | 密码 | 备注 |
| --- | --- | --- |
| `lzk` | `123456` | 脚本内置示例用户 |
| `zhangsan` | `123456` | 脚本内置示例用户 |
| `小王` | `123456` | 脚本内置示例用户 |

也可在登录界面直接点击「注册」创建新用户。

---

<a id="notes"></a>
## ⚠️ 注意事项

- **数据库名为中文 `最简小系统`**：`CREATE DATABASE` 与 JDBC URL 中的名称必须完全一致。
- **默认连接凭据**：`DBUtils` 中硬编码 `root / root`，部署到真实环境时请修改。
- **明文密码**：示例项目，密码未加密，仅用于学习。
- **驱动 jar 不在仓库内**：请按「安装」步骤自行下载并放入 `lib/`。

---

<a id="license"></a>
## 📄 许可证

本项目基于 [MIT 许可证](LICENSE) 发布。你可以自由使用、复制、修改和再分发，但须保留版权声明与许可声明。

---

<div align="center">Made with ❤️ by <a href="https://github.com/Je-taimais">Je-taimais</a> · <a href="README_EN.md">English</a></div>

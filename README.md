# PostgreSQL Basics



### 📌 What is PostgreSQL?

**Answer:**  
PostgreSQL is a powerful, open-source, object-relational database management system (RDBMS). It is widely used for storing, retrieving, and managing data securely and efficiently.

---

### 📂 What is the purpose of a database schema in PostgreSQL?

**Answer:**  
A schema in PostgreSQL is a logical container or namespace that holds database objects like tables, views, indexes, functions, etc. Multiple schemas can exist in a single database, helping organize and manage objects efficiently.

---

### 🔑 Explain the Primary Key and Foreign Key concepts in PostgreSQL.

**Primary Key:**  
A column or a set of columns that uniquely identify each row in a table. It must be unique and cannot contain NULL values.

**Foreign Key:**  
A column or set of columns in a table that refers to the primary key in another table. It helps maintain referential integrity between related data.

---

### 🔤 What is the difference between the `VARCHAR` and `CHAR` data types?

- **VARCHAR**: Variable-length character type, stores strings up to a defined length. Efficient for storing text of varying size.
- **CHAR**: Fixed-length character type, always stores exactly the defined length. Pads with spaces if the input is shorter.

---

### 📏 What are the `LIMIT` and `OFFSET` clauses used for?

- **LIMIT**: Restricts the number of rows returned by a query.
- **OFFSET**: Skips a specified number of rows before starting to return rows.

---


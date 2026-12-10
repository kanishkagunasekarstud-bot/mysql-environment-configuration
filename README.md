# MySQL Environment Configuration

## Project Overview
This project demonstrates the configuration of a MySQL database environment and its integration with Node.js. It uses a Library Management System as an example to manage books, members, and borrowing records.

## Technologies Used
- MySQL Community Server
- MySQL Workbench
- Node.js
- JavaScript
- mysql2 package
- dotenv package
- Visual Studio Code

## Database Configuration
- Database Name: `internship_db`
- Character Set: `utf8mb4`
- Collation: `utf8mb4_unicode_ci`

## Database Tables

### 1. Books
Stores book information, including title, author, category, and available copies.

### 2. Members
Stores library member details, including name, email, phone number, and joining date.

### 3. Borrowings
Stores borrowing information and connects books with members using foreign keys.

## SQL Operations
The project demonstrates:
- Database creation and configuration.
- MySQL user creation and permissions.
- Table creation with primary and foreign keys.
- Inserting sample records.
- Filtering available books.
- Retrieving currently borrowed books.
- Joining multiple tables to display borrowing details.

## Node.js Integration
Node.js is connected to MySQL using the `mysql2` package. The `dotenv` package is used to manage database credentials securely.

## Project Files
- `schema.sql` – Database schema and sample data.
- `db.js` – MySQL connection configuration.
- `app.js` – Tests the database connection and retrieves the MySQL version.
- `.env` – Local database credentials (not uploaded).
- `.gitignore` – Excludes sensitive files and dependencies.
- `screenshots/` – Screenshots of SQL query results.

## How to Run
1. Install MySQL Server and Node.js.
2. Execute `schema.sql` in MySQL Workbench.
3. Configure your local `.env` file.
4. Install dependencies using `npm install`.
5. Run the application using `node app.js`.

## Learning Outcomes
- Learned MySQL database configuration.
- Practiced SQL queries and database relationships.
- Understood MySQL user permissions.
- Connected MySQL with Node.js.
- Practiced environment variable management.

## Author
Kanishka G

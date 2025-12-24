# Bank Management System (Java Swing)

A desktop ATM-style banking application built with Java Swing and MySQL. This project simulates a real-world banking system with user authentication, multi-step signup, and core banking transactions including deposit, withdrawal, fast cash, balance enquiry, and mini statement.

## Features
- **User authentication**: Login with card number and PIN via `Login`.
- **Multi-step signup**: Three-step account opening flow via `Signup`, `Signup2`, and `Signup3`.
- **Dashboard**: Transaction menu with actions in `main_Class`.
- **Deposit**: Add funds in `Deposit`.
- **Cash withdrawal**: Withdraw arbitrary amounts with balance checks in `Withdrawl`.
- **Fast cash**: Quick fixed-amount withdrawals in `FastCash`.
- **Balance enquiry**: Show computed balance in `BalanceEnquriy`.
- **Mini statement**: Show masked card number, recent transactions, and current balance in `mini`.

## Tech Stack
- **Language/UI**: Java 8+ (Swing, AWT)
- **Database**: MySQL 8.x
- **JDBC**: MySQL Connector/J
- **Extra UI**: JCalendar (`com.toedter.calendar.JDateChooser`) used in `Signup`

## Source Layout
- `src/bank/management/system/`
  - `Login.java`: Sign-in UI (card number + PIN) and navigation to dashboard.
  - `main_Class.java`: Main transaction menu (Deposit, Withdraw, Fast Cash, Mini Statement, PIN Change, Balance Enquiry, Exit).
  - `Deposit.java`: Deposit flow (inserts a transaction).
  - `Withdrawl.java`: Withdrawal flow with balance computation and limits.
  - `FastCash.java`: Fixed-amount withdrawals.
  - `BalanceEnquriy.java`: Displays current balance.
  - `mini.java`: Mini statement with masked card number and transaction history.
  - `Signup.java`, `Signup2.java`, `Signup3.java`: 3-page application form (personal, additional, and account details).
  - `Connn.java`: JDBC connection helper (creates `Connection` and `Statement`).
- `database.sql`: Database and table definitions plus example seed row.
- `src/bank/management/system/icon/`: Expected image assets (e.g., `atm2.png`, `bank.png`, `card.png`, `backbg.png`).

## Prerequisites
- JDK 8 or newer
- MySQL Server 8.x
- MySQL Connector/J jar on the classpath
- JCalendar (for `JDateChooser`) jar on the classpath
- Eclipse (optional; project files are included) or any Java IDE

## Database Setup
1. Start MySQL and create schema/tables:
   - Run `database.sql` in your MySQL client:
     - Creates database `bankSystem` and tables `signup`, `signuptwo`, `signupthree`, `login`, `bank`.
     - Inserts a sample `login` row for quick testing.

2. Configure credentials and URL:
   - File: `src/bank/management/system/Connn.java`
   - Defaults:
     - URL: `jdbc:mysql://localhost:3306/bankSystem`
     - User: `root`
     - Password: `363364`
   - Ensure these match your local MySQL setup.

3. Important schema notes:
   - Application code refers to transaction columns `pin`, `date`, `type`, `amount` in table `bank` and uses `INSERT` without explicit column names.
   - The provided `database.sql` defines `bank` as `(id, pin, txn_date, type, amount)` and enforces a foreign key on `pin`.
   - For compatibility with the current code, use a `bank` table that matches the code’s expectations (names and insert behavior). Example compatible DDL:
     ```sql
     CREATE TABLE bank (
       pin    VARCHAR(10),
       date   VARCHAR(50),
       type   VARCHAR(20),
       amount INT
     );
     ```
   - If you prefer to keep the `id` and `txn_date` structure from `database.sql`, then adapt the schema to allow implicit inserts (defaults) or provide insert triggers. The code is not currently enumerating columns in INSERT statements.
 
### Run from IDE (Eclipse)
- Import as Existing Java Project.
- Ensure the following are on the Project Build Path:
  - MySQL Connector/J jar
  - JCalendar jar
- Place required icons in `src/bank/management/system/icon/`.
- Launch `Login` (class `bank.management.system.Login`) to start the app.
 

## Usage Flow
- Start at `Login`.
- New users: click Sign Up to complete `Signup` → `Signup2` → `Signup3`.
- Existing users: enter Card No and PIN, then proceed to `main_Class`.
- Use the dashboard buttons to deposit, withdraw, fast cash, view balance or mini statement, or exit.

## Assets
- The UI expects images accessible via `ClassLoader.getSystemResource("icon/...")`.
- Ensure files like `atm2.png`, `bank.png`, `card.png`, `backbg.png` exist under `src/bank/management/system/icon/`.

 

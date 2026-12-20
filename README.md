# Smart Maintenance & Complaint Management System

A modern, full-featured Windows desktop application built with **Python**, **CustomTkinter**, **MySQL**, **Matplotlib**, **Pillow**, **bcrypt**, and **ReportLab**.

Designed as a complete college-level academic project with modular architecture, normalized relational database design, role-based access control (RBAC), real-time status tracking, analytics dashboards, in-app notifications, and CSV/PDF report exports.

---

## Key Features

### 1. Secure Authentication & RBAC
- Split-screen login UI with show/hide password toggle, email/username login, and **Forgot Password** guidance modal.
- **bcrypt** salted password hashing (never stores plaintext passwords).
- Student self-registration with strict validation and duplicate checks.
- Maintenance Staff accounts created exclusively by Administrators.
- First Admin account created securely via `setup_admin.py` (hidden password prompt or `.env` variables — zero hardcoded passwords).
- Role-based permissions enforced in **both** the UI and backend service methods.

### 2. Student / User Portal
- Overview dashboard with 4 KPI cards (Total, Pending, In Progress, Completed) and recent complaints.
- **Register Complaint** form with auto-generated Complaint ID (`CMP-YYYYMMDD-0001`), 8 categories, priority selector, location, description, live timestamp, and **optional photo upload with thumbnail preview**.
- **My Complaints** table with search, category/priority/status filters.
- Full **Complaint Details & Tracking** modal with image preview, assigned staff info, admin/resolution remarks, status history timeline, and **1–5 star feedback/rating** after completion.
- Profile editor & secure password change dialog.

### 3. Administrator Dashboard
- **7 KPI cards**: Total Complaints, Pending, In Progress, Completed, High/Critical Open, Registered Students, Active Staff.
- **Priority Watch** alert panel highlighting open Critical & High priority complaints.
- **4 embedded Matplotlib charts**: Complaints by Category, Complaints by Status (donut), Monthly Complaint Statistics, and Staff Performance (Assigned vs Completed).
- **Complaint Management**: search, filter, view details, modify priority, save admin remarks.
- **Smart Complaint Assignment Center**: ranks active staff by specialization match, availability, and lowest active workload; supports reassignment with full audit history and in-app notifications to both staff and student.
- **Staff Management**: add, edit, activate/deactivate, or safely delete staff accounts with workload and rating metrics.
- **User Management**: search registered students, view details & recent complaints, activate/deactivate accounts.
- **Reports & Export**: date-filtered Complaints Report, Staff Performance Report, and Monthly Statistics Report with live preview and **CSV / PDF export**.
- **System Settings**: edit database-backed application settings, update admin profile/password, inspect system info, and launch the MySQL connection configurator.

### 4. Maintenance Staff Dashboard
- Overview with 4 KPI cards (Total Assigned, Pending, In Progress, Completed) and average student feedback rating.
- **My Assigned Complaints** table with search, status/priority filters, and strict ownership enforcement.
- Update status (`Assigned` → `In Progress` → `Completed`). Marking **Completed** requires a resolution description and completion date, with optional repair cost and additional remarks.
- Profile editor including availability status (`Available`, `Busy`, `On Leave`) and password change.

---

## Project Structure

```text
Complaint management system/
├── main.py                      # Desktop application entrypoint
├── setup_admin.py               # Secure CLI script to create first Admin account
├── requirements.txt             # Python dependencies
├── .env.example                 # Template configuration file
├── .gitignore
├── setup.bat                    # Automated virtualenv + pip installer
├── init_database.bat            # MySQL schema initializer + optional Admin setup
├── run.bat                      # Launches the desktop app
├── config/
│   └── settings.py              # Loads .env settings and domain constants
├── database/
│   ├── schema.sql               # Normalized MySQL schema (8 tables)
│   ├── connection.py            # Parameterized query helpers & friendly errors
│   └── init_db.py               # Automatic database & tables initializer
├── authentication/
│   ├── security.py              # bcrypt hashing & RBAC require_role()
│   ├── auth_service.py          # Login, registration, admin creation, profile updates
│   ├── login.py                 # Modern split-screen Login UI
│   └── register.py              # Student registration UI
├── modules/
│   ├── complaints.py            # Complaint CRUD, tracking, KPIs
│   ├── assignments.py           # Smart suggestion & assignment/reassignment
│   ├── staff_management.py      # Staff CRUD & workload metrics
│   ├── user_management.py       # Student directory & activation
│   ├── notifications.py         # In-app notifications
│   ├── feedback.py              # Post-completion 1–5 star ratings
│   ├── settings_manager.py      # Persistent system_settings manager
│   └── reports.py               # Analytics queries + CSV & PDF exporters
├── dashboards/
│   ├── student_dashboard.py
│   ├── admin_dashboard.py
│   └── staff_dashboard.py
├── ui/
│   ├── theme.py                 # Design palette, fonts & Treeview styling
│   ├── components.py            # StatCard, DataTable, DashboardShell, badges
│   ├── charts.py                # Matplotlib embedded chart builders
│   └── dialogs.py               # All role-aware modal dialogs
├── utils/
│   ├── helpers.py               # Formatting, uploads, Pillow logo/ICO generator
│   └── validators.py            # Email, phone, password, date, cost, image validators
├── assets/                      # Auto-generated logo.png & app_icon.ico
├── uploads/                     # Stored complaint photos
├── exports/                     # Default export folder for CSV / PDF reports
└── tests/
    ├── test_auth.py
    ├── test_complaints.py
    └── test_database.py
```

---

## Database Schema (`smart_maintenance_db`)

8 normalized InnoDB tables with primary keys, foreign keys, unique constraints, indexes, and timestamps:
1. `users` — unified accounts table (`student`, `admin`, `staff`) with bcrypt hashes
2. `staff` — extended maintenance technician details, specialization, and availability
3. `complaints` — core complaint records, priority, status, image path, remarks, repair cost
4. `complaint_assignments` — full assignment & reassignment audit log
5. `complaint_status_history` — immutable lifecycle timeline (`Submitted → Pending → Assigned → In Progress → Completed`)
6. `notifications` — in-app notification feed for all roles
7. `feedback` — post-completion student ratings (1–5) & comments
8. `system_settings` — key-value application settings

---

## Complete Installation & Setup Guide (Windows)

### Step 1: Required Software
1. **Python 3.10 or newer** — download from [python.org](https://www.python.org/downloads/) (check **"Add Python to PATH"** during install).
2. **MySQL Server 8.0+** — install **either**:
   - **Option A (Recommended for students)**: **XAMPP** from [apachefriends.org](https://www.apachefriends.org/) → open XAMPP Control Panel → click **Start** next to **MySQL**. (Default user: `root`, empty password.)
   - **Option B**: **MySQL Community Server** from [dev.mysql.com](https://dev.mysql.com/downloads/mysql/) → complete installation, remember the `root` password you choose, and ensure the `MySQL80` Windows service is running.

### Step 2: Install Python Dependencies
Double-click **`setup.bat`** (or run in PowerShell/CMD):
```bat
setup.bat
```
This creates a local `.venv`, installs all packages from `requirements.txt`, and copies `.env.example` to `.env`.

### Step 3: Configure `.env` for MySQL
Open **`.env`** in Notepad and update the MySQL credentials to match your installation:
```env
DB_HOST=localhost
DB_PORT=3306
DB_NAME=smart_maintenance_db
DB_USER=root
DB_PASSWORD=your_mysql_password_here
```
*(If using default XAMPP MySQL, leave `DB_PASSWORD=` blank.)*

> **Tip:** You can also configure `.env` and initialize tables directly inside the app by clicking **Configure DB** on the Login screen!

### Step 4: Initialize the MySQL Database
Double-click **`init_database.bat`** (or run manually):
```bat
.venv\Scripts\python.exe -m database.init_db
```
This creates `smart_maintenance_db`, builds all 8 tables, and seeds default `system_settings`.

### Step 5: Create the First Admin Account
If you answered `N` in `init_database.bat`, run:
```bat
.venv\Scripts\python.exe setup_admin.py
```
Enter your Admin Full Name, Username, Email, optional Phone, and Password (hidden input). The password is hashed with **bcrypt** and stored securely.

### Step 6: Launch the Application
Double-click **`run.bat`** (or run):
```bat
.venv\Scripts\python.exe main.py
```

---

## How to Test All Three User Roles

1. **Admin Login**: Sign in with the username/email and password you created in `setup_admin.py`.
   - Go to **Staff Management → + Add Staff** and create at least one technician (e.g., Specialization: `Electrical`).
   - Log out.
2. **Student Registration & Login**: Click **Register as Student** on the login page, fill out the form, and sign in.
   - Go to **Register Complaint**, submit a complaint (optionally attach a PNG/JPG image), and verify it appears under **My Complaints** with status `Pending`.
   - Log out.
3. **Admin Assignment**: Log back in as Admin.
   - Open **Dashboard** to see live KPIs, Priority Watch, and Matplotlib charts.
   - Open **Assign Complaints**, select the complaint, pick the recommended technician, add instructions, and click **Assign / Reassign Complaint**.
   - Log out.
4. **Staff Resolution**: Log in with the Staff username/email and initial password you created.
   - Check the **Notifications** bell for the assignment alert.
   - Double-click the assigned task → set status to **In Progress** → Save → reopen → set status to **Completed** with a resolution description, completion date, and optional repair cost.
   - Log out.
5. **Student Feedback & Admin Reports**:
   - Log in as Student → open the completed complaint → view full timeline & resolution → submit a **5-star feedback rating**.
   - Log in as Admin → open **Reports & Export** → generate Complaints / Staff Performance / Monthly reports and test **Export CSV** and **Export PDF**.

---

## Running Automated Tests

```bat
.venv\Scripts\python.exe -m pytest -v
```
*(Live MySQL connectivity tests automatically run when MySQL is reachable and skip cleanly when offline.)*

---

## Troubleshooting Common Errors

| Issue | Solution |
| --- | --- |
| `Cannot reach MySQL server at localhost:3306` | Start MySQL in **XAMPP Control Panel** or **Windows Services** (`services.msc` → `MySQL80` → Start). |
| `Access denied for MySQL user 'root'` | Verify `DB_USER` and `DB_PASSWORD` in `.env` (for XAMPP default, keep `DB_PASSWORD=` empty). |
| `Database 'smart_maintenance_db' does not exist yet` | Run `init_database.bat` (or click **Configure DB → Save & Init DB** on the Login screen). |
| `No module named customtkinter` | Run `setup.bat` first and launch using `run.bat` so `.venv` is used. |
| `Image size exceeds 5 MB limit` | Choose a smaller PNG/JPG/WEBP file under 5 MB. |
| `Forgot Admin password` | Run `.venv\Scripts\python.exe setup_admin.py` to create a new Admin account with a new username/email, or update the hash securely. |

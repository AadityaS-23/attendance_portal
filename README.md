# 🧑‍💼 Attendance Portal (Full Stack Project)

A full-stack Attendance Management System built using React, Node.js, Express, and PostgreSQL.

---

## 🚀 Features

### 🔐 Authentication
- User registration & login
- JWT-based authentication
- Token expiry (15 minutes)
- Protected routes

### 🕒 Attendance
- Daily check-in
- Daily check-out
- Prevents multiple check-ins per day

### 📊 Timesheet
- View attendance history
- Calculates total working hours

### 📝 Leave Management
- Apply for leave
- View leave history
- Status tracking (pending)

### 🎨 UI/UX Enhancements
- Clean layout (Navbar + Footer)
- Toast notifications (react-hot-toast)
- Real-time form validation
- Show/hide password
- Responsive spacing & design

---

## 🛠 Tech Stack

### Frontend
- React.js
- Axios
- React Router
- React Hot Toast

### Backend
- Node.js
- Express.js
- Sequelize ORM

### Database
- PostgreSQL

---

## ⚙️ Setup Instructions

### 📦 Project Setup
Download the provided zip files and extract them.

---

## 🗄 Database Setup (Using database.sql)

1. Open PostgreSQL or pgAdmin
2. Create a database:

```sql
CREATE DATABASE attendance_db;
Open Query Tool
Load and run the provided .sql file
```

## Backend Setup
cd backend
npm install

Create .env file inside backend:

PORT=5000
JWT_SECRET=attendance_secret_123

DB_NAME=attendance_db
DB_USER=postgres
DB_PASSWORD=your_postgres_password
DB_HOST=localhost

Run Backend : 
node server.js


## Frontend Setup
cd frontend
npm install
npm start

▶️ Running the Application

Run both servers simultaneously:

Terminal 1 (Backend)
  >> 
  cd backend
  node server.js

Terminal 2 (Frontend)
  >>
  cd frontend
  npm start




🔑 Key Implementations
-JWT authentication with expiry handling
-Axios interceptors for token management
-Unique username constraint (DB + backend validation)
-Real-time form validation
-Error handling with toast notifications
-Modular architecture (controllers, routes, services)
  
⚠️ Important Notes
-Ensure PostgreSQL is running before starting backend
-Ensure database credentials in .env are correct  

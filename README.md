# User Management Full-Stack Application

This project consists of a **Node.js backend** with MySQL database and a **React frontend**.

## Project Structure

```
Prefinal Project/
├── backend/          # Node.js Express server
├── frontend/         # React application
├── database/         # Database setup files
└── README.md         # This file
```

## Prerequisites

Before running this project, make sure you have installed:

- **Node.js** (v14 or higher) - [Download here](https://nodejs.org/)
- **MySQL** (v5.7 or higher) - [Download here](https://dev.mysql.com/downloads/)
- **Git** - [Download here](https://git-scm.com/)

## Database Setup

### 1. Install MySQL

If you haven't installed MySQL yet, download and install it from the official website.

### 2. Create Database

Open MySQL and run the following commands:

```sql
CREATE DATABASE itelective;
USE itelective;

CREATE TABLE meal (
    idmeal INT AUTO_INCREMENT PRIMARY KEY,
    meal VARCHAR(101) NOT NULL,
    category VARCHAR(25),
    area VARCHAR(25),
    instructions VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Optional: Insert sample data
INSERT INTO meal (meal, category, area, instructions) VALUES
('Chicken Adobo', 'Main Course', 'Filipino', 'Marinate chicken in soy sauce and vinegar, then simmer until tender'),
('Sinigang', 'Soup', 'Filipino', 'Boil pork with tamarind and vegetables'),
('Lumpia', 'Appetizer', 'Filipino', 'Wrap vegetables or meat in spring roll wrapper and fry');
```

### 3. Configure MySQL User

Make sure your MySQL user has the correct credentials:
- **Username:** `root`
- **Password:** `root`

To set this up, run in MySQL:

```sql
ALTER USER 'root'@'localhost' IDENTIFIED BY 'root';
FLUSH PRIVILEGES;
```

## Backend Setup

### 1. Navigate to backend directory

```bash
cd backend
```

### 2. Install dependencies

```bash
npm install
```

The backend uses:
- `express` - Web framework
- `mysql` - Database connection
- `cors` - Enable cross-origin requests
- `body-parser` - Parse request bodies

### 3. Start the backend server

```bash
npm start
```

The backend server will run on **http://localhost:3001**

### Backend API Endpoints

- `GET /viewmeals` - Get all meals
- `GET /getmeal/:idmeal` - Get a specific meal by ID
- `POST /insertmeal` - Create a new meal
- `PUT /updatemeal` - Update an existing meal

## Frontend Setup

### 1. Open a new terminal and navigate to frontend directory

```bash
cd frontend
```

### 2. Install dependencies

```bash
npm install
```

The frontend uses:
- `react` - UI library
- `react-router-dom` - Routing
- `axios` - HTTP requests
- `bootstrap` (Bootswatch Lux theme) - Styling

### 3. Start the React development server

```bash
npm start
```

The frontend will run on **http://localhost:3000** and automatically open in your browser.

## Using the Application

### Navigation

The app includes the following pages:
- **Home** - Welcome page
- **Portfolio** - Portfolio page
- **Login** - Login form (demo: username: `admin`, password: `adpw`)
- **Adobo** - Form to insert new meals into the database
- **Meal View** - Table displaying all meals from the database with update functionality

### Features

1. **View Meals** - Go to "Meal View" to see all meals in a table
2. **Add Meals** - Go to "Adobo" page and fill out the form to add new meals
3. **Update Meals** - Click on a row in the Meal View table, then click "Update Meal" button
4. **Forms submit to database** - All form submissions are saved to the MySQL database

## Troubleshooting

### Backend won't start
- Make sure MySQL is running
- Check that database `itelective` exists
- Verify MySQL credentials (username: `root`, password: `root`)
- Make sure port 3001 is not in use

### Frontend won't connect to backend
- Ensure backend is running on port 3001
- Check browser console for CORS errors
- Verify the API URL in frontend code is `http://localhost:3001`

### Database connection errors
- Verify MySQL service is running:
  ```bash
  # macOS
  mysql.server status
  # or
  brew services list | grep mysql
  ```
- Start MySQL if needed:
  ```bash
  # macOS
  mysql.server start
  # or
  brew services start mysql
  ```

## Development Notes

- Backend runs on port **3001**
- Frontend runs on port **3000**
- Database name: **itelective**
- CORS is configured to allow requests from `http://localhost:3000`

## Technologies Used

### Backend
- Node.js
- Express.js
- MySQL
- CORS
- Body-parser

### Frontend
- React
- React Router DOM
- Axios
- Bootstrap (Bootswatch Lux theme)
- HTML/CSS

## Additional Commands

### Backend
```bash
npm start          # Start the server
```

### Frontend
```bash
npm start          # Start development server
npm run build      # Build for production
npm test           # Run tests
```

## License

This is a class project for educational purposes.

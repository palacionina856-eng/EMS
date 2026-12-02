EMPLOYEE MANAGEMENT SYSTEM - SETUP GUIDE
========================================

1. Install XAMPP and VSCode.
2. Copy the employee_management_system folder into:
   C:\xampp\htdocs\
3. Open XAMPP Control Panel and start Apache and MySQL.
4. Open http://localhost/phpmyadmin/
5. Click the Import tab. Choose database.sql from this project and click Import/Go.
   (Alternatively open database.sql, copy its SQL, and run it in phpMyAdmin.)
6. Open in browser:
   http://localhost/employee_management_system/setup.php
7. When it says setup complete, DELETE setup.php from the project folder.
8. Open:
   http://localhost/employee_management_system/

DEMO LOGIN
Admin: username admin | password admin123
Staff: username staff | password staff123

FEATURES
- Login/logout with PHP sessions and password_hash/password_verify
- Admin and staff role permissions
- Dashboard counts
- Employee Create, Read, Update, Delete (admin only)
- Employee search
- Department and position viewing; admin can add
- PDO prepared statements and basic validation

IMPORTANT
- This is a classroom local XAMPP project. Change demo passwords before any real deployment.
- Keep setup.php deleted after account creation.
- The project uses the default XAMPP MySQL username root and blank password.

<?php
// Run once after importing database.sql, then DELETE this file.
require_once "config/database.php";
$accounts = [
    ["admin", password_hash("admin123", PASSWORD_DEFAULT), "admin"],
    ["staff", password_hash("staff123", PASSWORD_DEFAULT), "staff"]
];
$stmt = $pdo->prepare("INSERT INTO users(username,password,role) VALUES(?,?,?) ON DUPLICATE KEY UPDATE username=username");
foreach ($accounts as $account) $stmt->execute($account);
echo "Setup complete. Demo accounts created. Delete setup.php now.";

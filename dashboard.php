<?php
require_once "includes/auth_check.php";
require_once "config/database.php";
$employees = (int)$pdo->query("SELECT COUNT(*) FROM employees")->fetchColumn();
$departments = (int)$pdo->query("SELECT COUNT(*) FROM departments")->fetchColumn();
$positions = (int)$pdo->query("SELECT COUNT(*) FROM positions")->fetchColumn();
$pageTitle = "Dashboard";
require "includes/header.php";
?>
<h1>Dashboard</h1>
<p class="muted">Welcome, <?= htmlspecialchars($_SESSION["username"]) ?>. You are logged in as <?= htmlspecialchars(ucfirst($_SESSION["role"])) ?>.</p>
<div class="stats">
  <div class="stat"><span>Total Employees</span><strong><?= $employees ?></strong></div>
  <div class="stat"><span>Departments</span><strong><?= $departments ?></strong></div>
  <div class="stat"><span>Positions</span><strong><?= $positions ?></strong></div>
</div>
<section class="panel">
<h2>Getting Started</h2>
<p>Use the menu to view employees, departments, and positions. Administrators can add, edit, and delete records. Staff accounts can view records only.</p>
</section>
<?php require "includes/footer.php"; ?>

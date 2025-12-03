<?php
// fix_passwords.php - HAPUS SETELAH PAKAI!
require_once 'config/koneksi.php';
require_once 'config/config.php';

$password = 'password123';
$hash = password_hash($password, PASSWORD_DEFAULT);

$db = Database::getConnection();
$stmt = $db->prepare("UPDATE users SET password_hash = ? WHERE username IN ('admin', 'kasir1', 'user1')");
$stmt->execute([$hash]);

echo "<h1>✅ FIXED! Password 'password123' untuk:</h1>";
echo "<ul>";
echo "<li><strong>admin</strong> / password123</li>";
echo "<li><strong>kasir1</strong> / password123</li>";
echo "<li><strong>user1</strong> / password123</li>";
echo "</ul>";
echo "<p><strong>Hash digunakan:</strong><br>de>$hash</code></p>";
echo "<a href='public/' class='btn btn-success'>→ TEST LOGIN</a>";
?>
<!DOCTYPE html>
<html>
<head><title>Fix Passwords</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-5 bg-light">
<div class="container text-center">
    <style>code{background:#333;color:#fff;padding:1rem;border-radius:5px;font-size:14px;}</style>
</div>
</body>
</html>

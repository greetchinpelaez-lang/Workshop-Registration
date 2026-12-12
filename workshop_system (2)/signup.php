<?php
include 'db.php';

if (isset($_SESSION['user_id'])) {
    redirect($_SESSION['role'] === 'admin' ? "admin.php" : "index.php");
}

$error = "";

if (isset($_POST['signup'])) {
    $fullname = trim($_POST['fullname']);
    $username = trim($_POST['username']);
    $email    = trim($_POST['email']);
    $phone    = trim($_POST['phone']);
    $password = $_POST['password'];

    if (strlen($password) < 6) {
        $error = "Password must be at least 6 characters.";
    } elseif (row("SELECT id FROM users WHERE username = ? OR email = ?", [$username, $email])) {
        $error = "Username or Email is already taken.";
    } else {
        q("INSERT INTO users (username, password, role, fullname, email, phone) VALUES (?, ?, 'participant', ?, ?, ?)",
          [$username, password_hash($password, PASSWORD_DEFAULT), $fullname, $email, $phone]);
        redirect("login.php", "Account created! Please login.");
    }
}
?>
<!DOCTYPE html>
<html>
<head>
    <title>Sign Up - Workshop Registration</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="login-box">
    <h2>Participant Sign Up</h2>
    <p class="subtitle">Create an account to join workshops</p>

    <?php if ($error): ?><div class="msg-error"><?= e($error) ?></div><?php endif; ?>

    <form method="POST">
        <label>Full Name</label>
        <input type="text" name="fullname" value="<?= e($_POST['fullname'] ?? '') ?>" required>

        <label>Username</label>
        <input type="text" name="username" value="<?= e($_POST['username'] ?? '') ?>" required>

        <label>Email</label>
        <input type="email" name="email" value="<?= e($_POST['email'] ?? '') ?>" required>

        <label>Phone Number</label>
        <input type="text" name="phone" value="<?= e($_POST['phone'] ?? '') ?>" required>

        <label>Password (min. 6 characters)</label>
        <input type="password" name="password" minlength="6" required>

        <button type="submit" name="signup" class="btn-green">Create Account</button>
    </form>

    <p class="bottom-link">Already have an account? <a href="login.php">Login here</a></p>
</div>
</body>
</html>

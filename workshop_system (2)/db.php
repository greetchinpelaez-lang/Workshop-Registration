<?php
session_start();
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

try {
    $conn = new mysqli("localhost", "root", "", "regist_db");
    $conn->set_charset("utf8mb4");
} catch (mysqli_sql_exception $e) {
    die("Database connection failed.");
}

function e($value)
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

function q($sql, $params = [])
{
    global $conn;
    $stmt = $conn->prepare($sql);
    if ($params) {
        $stmt->bind_param(str_repeat('s', count($params)), ...$params);
    }
    $stmt->execute();
    return $stmt;
}

function rows($sql, $params = [])
{
    return q($sql, $params)->get_result()->fetch_all(MYSQLI_ASSOC);
}

function row($sql, $params = [])
{
    return rows($sql, $params)[0] ?? null;
}

function redirect($url, $msg = "", $type = "success")
{
    if ($msg !== "") {
        $_SESSION['flash'] = [$type, $msg];
    }
    header("Location: $url");
    exit;
}

function flash()
{
    if (empty($_SESSION['flash'])) {
        return "";
    }
    [$type, $msg] = $_SESSION['flash'];
    unset($_SESSION['flash']);
    return '<div class="msg-' . e($type) . '">' . e($msg) . '</div>';
}

function require_role($role)
{
    if (!isset($_SESSION['user_id']) || $_SESSION['role'] !== $role) {
        redirect("login.php");
    }
}

function csrf_field()
{
    if (empty($_SESSION['csrf'])) {
        $_SESSION['csrf'] = bin2hex(random_bytes(16));
    }
    return '<input type="hidden" name="csrf" value="' . $_SESSION['csrf'] . '">';
}

function csrf_check()
{
    if ($_SERVER['REQUEST_METHOD'] === 'POST'
        && !hash_equals($_SESSION['csrf'] ?? '', $_POST['csrf'] ?? '')) {
        die("Invalid request.");
    }
}

function cancel_registration($id)
{
    $reg = row("SELECT workshop_id, status FROM registrations WHERE id = ?", [$id]);
    if (!$reg || $reg['status'] === 'Cancelled') {
        return;
    }

    q("UPDATE registrations SET status = 'Cancelled' WHERE id = ?", [$id]);

    if ($reg['status'] === 'Registered') {
        $next = row("SELECT id FROM registrations WHERE workshop_id = ? AND status = 'Waitlisted' ORDER BY id LIMIT 1", [$reg['workshop_id']]);
        if ($next) {
            q("UPDATE registrations SET status = 'Registered' WHERE id = ?", [$next['id']]);
        }
    }
}

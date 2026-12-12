<?php
include 'db.php';
require_role('admin');
csrf_check();
include 'portal_logic.php';

if (isset($_POST['add_venue'])) {
    q("INSERT INTO venues (venue_name, location, capacity) VALUES (?, ?, ?)",
      [trim($_POST['venue_name']), trim($_POST['location']), max(1, (int) $_POST['capacity'])]);
    redirect("admin.php", "Venue added successfully.");
}

if (isset($_POST['add_workshop'])) {
    q("INSERT INTO workshops (venue_id, title, category, instructor, description, event_date, fee, max_slots)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?)",
      [(int) $_POST['venue_id'], trim($_POST['title']), trim($_POST['category']), trim($_POST['instructor']),
       trim($_POST['description']), $_POST['event_date'], max(0, (float) $_POST['fee']), max(1, (int) $_POST['max_slots'])]);
    redirect("admin.php", "Workshop added successfully.");
}

if (isset($_POST['del_workshop'])) {
    $id = (int) $_POST['del_workshop'];
    q("DELETE p FROM payments p JOIN registrations r ON r.id = p.registration_id WHERE r.workshop_id = ?", [$id]);
    q("DELETE FROM registrations WHERE workshop_id = ?", [$id]);
    q("DELETE FROM workshops WHERE id = ?", [$id]);
    redirect("admin.php", "Workshop deleted.");
}

if (isset($_POST['toggle_pay'])) {
    $reg_id  = (int) $_POST['toggle_pay'];
    $payment = row("SELECT payment_status FROM payments WHERE registration_id = ?", [$reg_id]);

    if ($payment && $payment['payment_status'] === 'Unpaid') {
        q("UPDATE payments SET payment_status = 'Paid', payment_method = 'Cash', reference_number = ?, payment_date = NOW()
           WHERE registration_id = ?", ["OR-" . random_int(10000, 99999), $reg_id]);
    } elseif ($payment) {
        q("UPDATE payments SET payment_status = 'Unpaid', payment_method = 'Pending', reference_number = NULL, payment_date = NULL
           WHERE registration_id = ?", [$reg_id]);
    }
    redirect("admin.php", "Payment status updated.");
}

if (isset($_POST['cancel_reg'])) {
    cancel_registration((int) $_POST['cancel_reg']);
    redirect("admin.php", "Registration cancelled.");
}

$revenue = row("SELECT SUM(p.amount) AS total FROM payments p
                JOIN registrations r ON r.id = p.registration_id
                WHERE p.payment_status = 'Paid' AND r.status = 'Registered'")['total'] ?? 0;
$reg_count = row("SELECT COUNT(*) AS total FROM registrations WHERE status = 'Registered'")['total'];
$paid_count = row("SELECT COUNT(*) AS total FROM payments p
                   JOIN registrations r ON r.id = p.registration_id
                   WHERE p.payment_status = 'Paid' AND r.status = 'Registered'")['total'];

$participants = rows("
    SELECT u.id, u.fullname, u.username, u.email, u.phone,
           (SELECT COUNT(*) FROM registrations r WHERE r.user_id = u.id AND r.status != 'Cancelled') AS reg_total
    FROM users u
    WHERE u.role = 'participant'
    ORDER BY u.fullname");

$venues = rows("SELECT id, venue_name FROM venues");
$workshops = rows("SELECT id, title, event_date FROM workshops ORDER BY event_date DESC");
$records = rows("
    SELECT r.id AS reg_id, r.status, u.fullname, u.email, w.title, p.payment_status, p.payment_method, p.reference_number
    FROM registrations r
    JOIN users u ON r.user_id = u.id
    JOIN workshops w ON r.workshop_id = w.id
    LEFT JOIN payments p ON r.id = p.registration_id
    WHERE r.status != 'Cancelled'
    ORDER BY r.id DESC");
?>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Workshop System</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="container">
    <div class="topbar">
        <div>Admin Panel: <strong><?= e($_SESSION['fullname']) ?></strong></div>
        <a href="logout.php" class="btn-red">Logout</a>
    </div>

    <h1>Admin Dashboard</h1>
    <p class="subtitle">Manage workshops, venues, and payments. The admin can also use every participant feature below.</p>

    <?= flash() ?>

    <div class="stats">
        <div class="stat-card">
            <span>Total Revenue</span>
            <h2>₱<?= number_format($revenue, 2) ?></h2>
        </div>
        <div class="stat-card">
            <span>Total Participants</span>
            <h2><?= count($participants) ?></h2>
        </div>
        <div class="stat-card">
            <span>Registered Participants</span>
            <h2><?= $reg_count ?></h2>
        </div>
        <div class="stat-card">
            <span>Paid Registrations</span>
            <h2><?= $paid_count ?></h2>
        </div>
    </div>

    <div class="box">
        <h3>Participants (<?= count($participants) ?>)</h3>
        <input type="text" id="searchParticipant" placeholder="Search name, username, email or phone..." onkeyup="filterParticipants()">
        <div class="scroll">
            <table id="participantTable">
                <tr>
                    <th>Name</th>
                    <th>Username</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Registrations</th>
                </tr>
                <?php foreach ($participants as $p): ?>
                <tr>
                    <td><strong><?= e($p['fullname']) ?></strong></td>
                    <td><?= e($p['username']) ?></td>
                    <td><?= e($p['email']) ?></td>
                    <td><?= e($p['phone']) ?></td>
                    <td><?= $p['reg_total'] ?></td>
                </tr>
                <?php endforeach; ?>
            </table>
        </div>
    </div>

    <div class="box">
        <h3>Participant Registrations</h3>
        <table>
            <tr>
                <th>Participant</th>
                <th>Workshop</th>
                <th>Status</th>
                <th>Payment</th>
                <th>Certificate</th>
                <th>Action</th>
            </tr>
            <?php if (!$records): ?>
                <tr><td colspan="6" class="center">No registrations yet.</td></tr>
            <?php endif; ?>
            <?php foreach ($records as $row): ?>
            <tr>
                <td>
                    <strong><?= e($row['fullname']) ?></strong><br>
                    <small><?= e($row['email']) ?></small>
                </td>
                <td><?= e($row['title']) ?></td>
                <td><span class="badge"><?= e($row['status']) ?></span></td>
                <td>
                    <form method="POST" class="inline">
                        <?= csrf_field() ?>
                        <input type="hidden" name="toggle_pay" value="<?= $row['reg_id'] ?>">
                        <button type="submit" class="badge <?= $row['payment_status'] === 'Paid' ? 'badge-paid' : 'badge-unpaid' ?>">
                            <?= e($row['payment_status']) ?> (Click to change)
                        </button>
                    </form>
                    <?php if ($row['reference_number']): ?>
                        <br><small><?= e($row['payment_method']) ?> - <?= e($row['reference_number']) ?></small>
                    <?php endif; ?>
                </td>
                <td>
                    <?php if ($row['status'] === 'Registered' && $row['payment_status'] === 'Paid'): ?>
                        <a href="certificate.php?id=<?= $row['reg_id'] ?>" target="_blank" class="btn-blue">Print</a>
                    <?php else: ?>
                        <small>Locked</small>
                    <?php endif; ?>
                </td>
                <td>
                    <form method="POST" class="inline" onsubmit="return confirm('Cancel this registration?');">
                        <?= csrf_field() ?>
                        <input type="hidden" name="cancel_reg" value="<?= $row['reg_id'] ?>">
                        <button type="submit" class="btn-red">Cancel</button>
                    </form>
                </td>
            </tr>
            <?php endforeach; ?>
        </table>
    </div>

    <div class="two-col">
        <div class="box">
            <h3>Add New Workshop</h3>
            <form method="POST">
                <?= csrf_field() ?>
                <label>Workshop Title</label>
                <input type="text" name="title" required>

                <label>Category</label>
                <input type="text" name="category" placeholder="e.g. Culinary Arts" required>

                <label>Instructor</label>
                <input type="text" name="instructor" required>

                <label>Venue</label>
                <select name="venue_id" required>
                    <?php foreach ($venues as $v): ?>
                        <option value="<?= $v['id'] ?>"><?= e($v['venue_name']) ?></option>
                    <?php endforeach; ?>
                </select>

                <label>Event Date</label>
                <input type="date" name="event_date" required>

                <label>Fee (0 for Free)</label>
                <input type="number" step="0.01" min="0" name="fee" value="0" required>

                <label>Max Slots</label>
                <input type="number" min="1" name="max_slots" value="30" required>

                <label>Description</label>
                <textarea name="description" rows="2"></textarea>

                <button type="submit" name="add_workshop" class="btn-green">Save Workshop</button>
            </form>
        </div>

        <div>
            <div class="box">
                <h3>Add New Venue</h3>
                <form method="POST">
                    <?= csrf_field() ?>
                    <label>Venue Name</label>
                    <input type="text" name="venue_name" required>

                    <label>Location</label>
                    <input type="text" name="location" required>

                    <label>Capacity</label>
                    <input type="number" min="1" name="capacity" value="50" required>

                    <button type="submit" name="add_venue" class="btn-blue btn-full">Save Venue</button>
                </form>
            </div>

            <div class="box">
                <h3>Workshop List</h3>
                <table>
                    <tr>
                        <th>Title</th>
                        <th>Date</th>
                        <th>Action</th>
                    </tr>
                    <?php foreach ($workshops as $ws): ?>
                    <tr>
                        <td><?= e($ws['title']) ?></td>
                        <td><?= e($ws['event_date']) ?></td>
                        <td>
                            <form method="POST" class="inline" onsubmit="return confirm('Delete workshop and its registrations?');">
                                <?= csrf_field() ?>
                                <input type="hidden" name="del_workshop" value="<?= $ws['id'] ?>">
                                <button type="submit" class="btn-red">Delete</button>
                            </form>
                        </td>
                    </tr>
                    <?php endforeach; ?>
                </table>
            </div>
        </div>
    </div>

    <h2 class="section-title">Participant Features</h2>
    <?php include 'portal_view.php'; ?>
</div>
<script>
function filterParticipants() {
    var term = document.getElementById('searchParticipant').value.toLowerCase();
    var rows = document.querySelectorAll('#participantTable tr');
    for (var i = 1; i < rows.length; i++) {
        rows[i].style.display = rows[i].innerText.toLowerCase().indexOf(term) > -1 ? '' : 'none';
    }
}
</script>
</body>
</html>

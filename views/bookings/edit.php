<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head><meta charset="UTF-8"><title>تعديل bookings</title>
<link rel="stylesheet" href="../assets/css/bootstrap.min.css"><link rel="stylesheet" href="../assets/css/style.css"></head>
<body>
<div class="sidebar"><?php include '../includes/sidebar.php'; ?></div>
<div class="main-content">
    <?php include '../includes/header.php'; ?>
    <div class="container mt-4">
        <h2>تعديل</h2>
        <?php if(isset($error)) echo "<div class='alert alert-danger'>$error</div>"; ?>
        <form method="post">
            <div class="mb-3"><label>user_id</label><input type="text" name="user_id" value="<?= $item['user_id'] ?>" class="form-control" required></div>
<div class="mb-3"><label>room_id</label><input type="text" name="room_id" value="<?= $item['room_id'] ?>" class="form-control" required></div>
<div class="mb-3"><label>checkin_date</label><input type="text" name="checkin_date" value="<?= $item['checkin_date'] ?>" class="form-control" required></div>
<div class="mb-3"><label>checkout_date</label><input type="text" name="checkout_date" value="<?= $item['checkout_date'] ?>" class="form-control" required></div>
<div class="mb-3"><label>total_price</label><input type="text" name="total_price" value="<?= $item['total_price'] ?>" class="form-control" required></div>
<div class="mb-3"><label>status</label><input type="text" name="status" value="<?= $item['status'] ?>" class="form-control" required></div>

            <button type="submit" name="submit" class="btn btn-primary">تحديث</button>
            <a href="bookings.php?action=list" class="btn btn-secondary">إلغاء</a>
        </form>
    </div>
</div>
</body>
</html>
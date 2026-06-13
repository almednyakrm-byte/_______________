<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head><meta charset="UTF-8"><title>تعديل rooms</title>
<link rel="stylesheet" href="../assets/css/bootstrap.min.css"><link rel="stylesheet" href="../assets/css/style.css"></head>
<body>
<div class="sidebar"><?php include '../includes/sidebar.php'; ?></div>
<div class="main-content">
    <?php include '../includes/header.php'; ?>
    <div class="container mt-4">
        <h2>تعديل</h2>
        <?php if(isset($error)) echo "<div class='alert alert-danger'>$error</div>"; ?>
        <form method="post">
            <div class="mb-3"><label>room_number</label><input type="text" name="room_number" value="<?= $item['room_number'] ?>" class="form-control" required></div>
<div class="mb-3"><label>type</label><input type="text" name="type" value="<?= $item['type'] ?>" class="form-control" required></div>
<div class="mb-3"><label>price_per_night</label><input type="text" name="price_per_night" value="<?= $item['price_per_night'] ?>" class="form-control" required></div>
<div class="mb-3"><label>is_available</label><input type="text" name="is_available" value="<?= $item['is_available'] ?>" class="form-control" required></div>
<div class="mb-3"><label>description</label><input type="text" name="description" value="<?= $item['description'] ?>" class="form-control" required></div>

            <button type="submit" name="submit" class="btn btn-primary">تحديث</button>
            <a href="rooms.php?action=list" class="btn btn-secondary">إلغاء</a>
        </form>
    </div>
</div>
</body>
</html>
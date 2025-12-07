<?php
session_start();
include('connect.php');

if (!isset($_SESSION['id'])) {
    header('Location: dangnhap.php');
    exit();
}

$id_user = $_SESSION['id'];
$id_donhang = isset($_GET['id']) ? (int)$_GET['id'] : 0;

// Lấy đơn hàng (đảm bảo đúng người dùng)
$sql_donhang = "SELECT * FROM don_hang WHERE id = '$id_donhang' AND id_nguoi_dung = '$id_user'";
$result_donhang = mysqli_query($conn, $sql_donhang);
$donhang = mysqli_fetch_assoc($result_donhang);

if (!$donhang) {
    echo "<script>alert('Không tìm thấy đơn hàng.'); window.location.href='thongtin_taikhoan.php';</script>";
    exit();
}

// Lấy chi tiết đơn hàng
$sql_chitiet = "SELECT * FROM chi_tiet_don_hang WHERE id_don_hang = '$id_donhang'";
$result_chitiet = mysqli_query($conn, $sql_chitiet);
?>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chi tiết đơn hàng #<?= $id_donhang ?></title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="tainguyen/css/header.css">
    <link rel="stylesheet" href="tainguyen/css/footer.css">
    <style>
        body { font-family: Arial, sans-serif }
        .chi-tiet{padding: 5% 10%}
        p {margin-bottom: 10px}
        table { border-collapse: collapse; width: 100%; background: #fff; margin-top:20px }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: center; }
        th { background-color: #f2f2f2; }
        h2 { margin-bottom: 20px; }
        .back { margin-top: 20px; display: inline-block; text-decoration: none; color: #3498db; }
    </style>
</head>
<body>

<?php include('thanhphanchung/header.php'); ?>
<div class="chi-tiet">
    <h2>Chi tiết đơn hàng #<?= $id_donhang ?></h2>

    <p><strong>Ngày đặt:</strong> <?= $donhang['ngay_dat'] ?></p>
    <p><strong>Phương thức thanh toán:</strong> <?= strtoupper($donhang['phuong_thuc_tt']) ?></p>
    <p><strong>Tổng tiền:</strong> <?= number_format($donhang['tong_tien'], 0, ',', '.') ?>₫</p>

    <table>
        <thead>
            <tr>
                <th>Tên sản phẩm</th>
                <th>Số lượng</th>
                <th>Giá (₫)</th>
                <th>Thành tiền (₫)</th>
            </tr>
        </thead>
        <tbody>
            <?php while ($item = mysqli_fetch_assoc($result_chitiet)): ?>
            <tr>
                <td><?= htmlspecialchars($item['ten_san_pham']) ?></td>
                <td><?= $item['so_luong'] ?></td>
                <td><?= number_format($item['gia'], 0, ',', '.') ?></td>
                <td><?= number_format($item['thanh_tien'], 0, ',', '.') ?></td>
            </tr>
            <?php endwhile; ?>
        </tbody>
    </table>
</div>

<a href="thongtin_taikhoan.php" class="back">← Quay lại</a>

<?php include('thanhphanchung/footer.php'); ?>

</body>
</html>

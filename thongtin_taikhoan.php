<?php
session_start();
include('connect.php');

if (!isset($_SESSION['id'])) {
    header('Location: dangnhap.php');
    exit();
}

$id = $_SESSION['id'];

// Lấy thông tin người dùng
$sql = "SELECT * FROM tai_khoan_nguoi_dung WHERE id = $id";
$result = mysqli_query($conn, $sql);
$user = mysqli_fetch_assoc($result);
?>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thông tin tài khoản</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="tainguyen/css/header.css">
    <link rel="stylesheet" href="tainguyen/css/footer.css">
    <style>
        * {
            font-family: Arial, sans-serif;
        }
        .user-info {
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
            background: #f5f5f5;
            border-radius: 10px;
            font-size: 18px;
        }
        .user-info h2 {
            margin-bottom: 20px;
        }
        .logout-button {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 16px;
            background: #e74c3c;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        .logout-button:hover {
            background: #c0392b;
        }
        .auth-banner {
            background-image: url("//bizweb.dktcdn.net/100/499/932/themes/926650/assets/breadcrumb-bg.jpg?1743048241538");
            background-size: cover;
            background-position: center;
            height: 250px;
            position: relative;
        }
        .auth-banner .overlay-dark {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.4); /* điều chỉnh độ tối ở đây */
            z-index: 1;
        }

        .auth-banner-overlay {
            position: absolute;
            bottom: 50px;
            left: 50%;
            transform: translateX(-50%);
            color: white;
            text-align: center;
            text-shadow: 1px 1px 4px rgba(0, 0, 0, 0.5);
            z-index: 2;
        }

        .auth-banner h1 {
            font-size: 28px;
            font-weight: bold;
        }

        .auth-banner p {
            margin-top: 10px;
            font-size: 14px;
        }
        .user-orders{
            padding: 0 10% 30px;
        }
        .user-orders h2 {
            margin-top: 40px;
            font-size: 22px;
        }
        .user-orders table {
            border-collapse: collapse;
        }
        .user-orders th, .user-orders td {
            padding: 10px;
            text-align: center;
        }
        .user-orders a {
            color: #2980b9;
            text-decoration: none;
        }
        .user-orders a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <?php include('thanhphanchung/header.php'); ?>

    <!-- Banner và tiêu đề -->
    <section class="auth-banner">
        <div class="overlay-dark"></div>
        <div class="auth-banner-overlay">
            <h1>Thông tin tài khoản</h1>
            <p><a style="color:white" href="trangchu.php">Trang chủ</a> &gt; Thông tin tài khoản tài khoản</p>
        </div>
    </section>

    <div class="user-info">
        <h2>Xin chào, <?php echo htmlspecialchars($user['ho_ten']); ?>!</h2>
        <p><strong>Email:</strong> <?php echo htmlspecialchars($user['email']); ?></p>
        <p><strong>Số điện thoại:</strong> <?php echo htmlspecialchars($user['so_dien_thoai']); ?></p>

        <a href="xuly_dangxuat.php" class="logout-button">Đăng xuất</a>
    </div>

    <?php
        $sql_donhang = "SELECT * FROM don_hang WHERE id_nguoi_dung = '$id' ORDER BY ngay_dat DESC";
        $result_donhang = mysqli_query($conn, $sql_donhang);
    ?>

    <div class="user-orders">
        <h2>Đơn hàng của bạn</h2>

        <?php if (mysqli_num_rows($result_donhang) > 0): ?>
            <table border="1" cellpadding="10" cellspacing="0" width="100%" style="margin-top: 20px; background: white;">
                <thead>
                    <tr style="background: #eee;">
                        <th>ID</th>
                        <th>Ngày đặt</th>
                        <th>Phương thức thanh toán</th>
                        <th>Tổng tiền</th>
                        <th>Chi tiết</th>
                    </tr>
                </thead>
                <tbody>
                    <?php while ($dh = mysqli_fetch_assoc($result_donhang)): ?>
                        <tr>
                            <td><?= $dh['id'] ?></td>
                            <td><?= $dh['ngay_dat'] ?></td>
                            <td><?= strtoupper($dh['phuong_thuc_tt']) ?></td>
                            <td><?= number_format($dh['tong_tien'], 0, ',', '.') ?>₫</td>
                            <td><a href="chitiet_donhang.php?id=<?= $dh['id'] ?>">Xem</a></td>
                        </tr>
                    <?php endwhile; ?>
                </tbody>
            </table>
        <?php else: ?>
            <p>Bạn chưa có đơn hàng nào.</p>
        <?php endif; ?>
    </div>


    <?php include('thanhphanchung/footer.php'); ?>

</body>
</html>

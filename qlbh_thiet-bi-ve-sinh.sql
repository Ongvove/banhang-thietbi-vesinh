SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

--Lệnh điều khiển đặc biệt của MySQL
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--

CREATE TABLE `chi_tiet_don_hang` (
  `id` int(11) NOT NULL,
  `id_don_hang` varchar(255) DEFAULT NULL,
  `id_san_pham` varchar(255) DEFAULT NULL,
  `ten_san_pham` varchar(255) DEFAULT NULL,
  `so_luong` varchar(255) DEFAULT NULL,
  `gia` varchar(255) DEFAULT NULL,
  `thanh_tien` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


INSERT INTO `chi_tiet_don_hang` (`id`, `id_don_hang`, `id_san_pham`, `ten_san_pham`, `so_luong`, `gia`, `thanh_tien`) VALUES
(1, '1', '1', 'Tủ chậu lavabo phòng tắm kiêm máy giặt', '1', '13500000', '13500000'),
(2, '2', '19', 'Bồn bán thông minh, cảm ứng đá chân xả nước', '1', '4500000', '4500000'),
(3, '3', '19', 'Bồn bán thông minh, cảm ứng đá chân xả nước', '1', '4500000', '4500000');

-- --------------------------------------------------------
CREATE TABLE `don_hang` (
  `id` int(11) NOT NULL,
  `id_nguoi_dung` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `ho_ten` varchar(255) DEFAULT NULL,
  `sdt` varchar(255) DEFAULT NULL,
  `dia_chi` varchar(255) DEFAULT NULL,
  `tinh` varchar(255) DEFAULT NULL,
  `quan` varchar(255) DEFAULT NULL,
  `phuong` varchar(255) DEFAULT NULL,
  `ghi_chu` varchar(255) DEFAULT NULL,
  `tong_tien` varchar(255) DEFAULT NULL,
  `ngay_dat` varchar(255) DEFAULT NULL,
  `phuong_thuc_tt` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `don_hang` (`id`, `id_nguoi_dung`, `email`, `ho_ten`, `sdt`, `dia_chi`, `tinh`, `quan`, `phuong`, `ghi_chu`, `tong_tien`, `ngay_dat`, `phuong_thuc_tt`) VALUES
(1, '1', 'ngocanhvu1711@gmail.com', 'Vũ Ngọc Ánh', '0382586626', '18 Hoàng Tăng Bí', 'Hà nội', 'Băc Từ liêm', 'đức thắng', '', '13500000', '2025-10-31 13:47:18', 'bank'),
(2, '1', 'ngocanhvu1711@gmail.com', 'Vũ Ngọc Ánh', '0382586626', '18 Hoàng Tăng Bí', 'Hà nội', 'Băc Từ liêm', 'đức thắng', '', '15000000', '2025-17-11 09:30:27', 'bank'),
(3, '14', 'thuyduong1801@gmail.com', 'Nguyễn Thuỳ Dương', '0327338862', 'Hà Nội', 'Hà Nội', 'Tây Hồ', 'Âu Cơ', '', '4500000', '2025-11-30 14:13:10', 'bank');

-- --------------------------------------------------------

CREATE TABLE `san_pham` (
  `id` int(255) NOT NULL,
  `ten_san_pham` varchar(255) NOT NULL,
  `gia` varchar(255) NOT NULL,
  `hinh_anh` varchar(255) NOT NULL,
  `id_loai_sp` varchar(255) DEFAULT NULL,
  `mo_ta` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `san_pham` (`id`, `ten_san_pham`, `gia`, `hinh_anh`, `id_loai_sp`, `mo_ta`) VALUES
(1, 'Tủ chậu lavabo phòng tắm kiêm máy giặt', '13500000', 'images/spmoi1.webp', 'lavabo', 'Tủ chậu lavabo kê máy giặt là một giải pháp thông minh để tiết kiệm không gian trong phòng tắm hoặc nhà vệ sinh. Nó kết hợp hai chức năng chính là tủ chậu lavabo và không gian để đặt máy giặt.'),
(2, 'Tủ chậu lavabo liền khối 2 tầng', '5590000', 'images/spmoi2.webp', 'lavabo', 'Thiết kế hiện đại:\r\nTủ chậu lavabo liền khối 2 tầng có thiết kế hiện đại và tinh tế, mang đến sự hòa quyện giữa đường nét mềm mại và góc cạnh tinh tế.'),
(3, 'Tủ chậu bo tròn kèm tủ gương thông minh', '9200000', 'images/spmoi3.webp', 'lavabo', 'Năm 2023 đã đánh dấu sự xuất hiện của một mẫu tủ chậu lavabo hoàn toàn mới với thiết kế bo tròn góc độc đáo và tiện dụng. Được thiết kế và sản xuất bởi các nhà thợ thủ công tài ba, '),
(4, 'Bàn đá đôi chống xước, bề mặt bóng, chậu liền mép', '2250000', 'images/spmoi4.webp', 'lavabo', 'Năm 2023 đã đánh dấu sự xuất hiện của một mẫu tủ chậu lavabo hoàn toàn mới với thiết kế bo tròn góc độc đáo và tiện dụng.'),
(5, 'Sen cây bàn phím đồng mạ crom bóng cao cấp', '1650000', 'images/spmoi5.webp', 'sen', 'Sản phẩm được thiết kế hiện đại,sang trọng tiện lợi cho người tiêu dùng\r\nCấu tạo bởi đồng và 5 lớp mạ crom giúp sản phẩm luôn sáng bóng,chống bám bẩn và đẽ dàng lau chùi vệ sinh'),
(6, 'Sen cây tắm mạ PVD màu ghi xám', '2850000', 'images/spmoi6.webp', 'sen', 'Sen cây sử dụng các phím độc lập, dễ dàng sự dụng cho trẻ nhỏ và người già\r\nCó màn hình hiển thị hiện độ, dễ dàng kiểm soát nhiệt độ nước sử dụng, tránh gây bỏng dát.'),
(7, 'Bồn tắm Massage đặt góc', '18500000', 'images/spmoi7.webp', 'bontam', 'Dòng nước nước xoáy vặn Massage tạo cảm giác thư giãn sảng khoái\r\nBao gồm bộ vòi xả bồn cao cấp'),
(8, 'Bồn tắm nằm đặt sàn tròn', '23900000', 'images/spmoi8.webp', 'bontam', 'Bồn tắm nhựa tròn cao cấp với chất liệu nhựa Acrylic không bị ố vàng theo thời gian. Bạn có thể sử dụng lên đến 30 năm. Bồn tắm nằm nhựa tròn được làm từ Acrylic có thể sử dụng lên đến 30 năm'),
(9, 'Bồn tắm đặt sàn massage 1.8m gồm vòi', '12000000', 'images/spmoi9.webp', 'bontam', 'Cách nhiệt: Bồn tắm được thiết kế hai lớp. Được tạo thành từ hai lớp Acrylic Lucite, mang lại khả năng cách nhiệt ong muốn lâu hơn trong khi ngâm.'),
(10, 'Bồn tắm đặt sàn massage 1.69m', '22500000', 'images/spmoi10.webp', 'bontam', 'Cách nhiệt: Thiết kế hai lớp. Được tạo thành từ hai lớp Acrylic Lucite,giữ nước ở nhiệt độ mong muốn lâu hơn trong khi ngâm mình trong bồn tắm Mowoen.'),
(11, 'Bồn tắm đặt sàn 1.37m', '16500000', 'images/spmoi11.webp', 'bontam', 'Bồn Tắm Đặt Sàn MOWOEN MW8225-137 có thiết kế hiện đại theo công thái học. Chất liệu hoàn toàn bằng sợi thủy tinh với lớp phủ Acrylic Lucite cho độ bền cao và sáng bóng.'),
(12, 'Bồn tắm đặt sàn 1.2m', '28500000', 'images/spmoi12.webp', 'bontam', 'Với thiết kế theo công thái học, bồn tắm đặt sàn MW8202-120 của MOWOEN mang đến những phút giây thư giãn tuyệt vời.'),
(13, 'Bồn tắm đặt sàn massage 1.7m', '22500000', 'images/spmoi13.webp', 'bontam', 'Cách nhiệt: Thiết kế hai lớp. Được tạo thành từ hai lớp Acrylic Lucite,giữ nước ở nhiệt độ mong muốn lâu hơn trong khi ngâm mình trong bồn tắm Mowoen.'),
(14, 'Bồn tắm đặt sàn 1.7m', '16500000', 'images/spmoi15.webp', 'bontam', 'Bồn Tắm Đặt Sàn MOWOEN MW8225-137 có thiết kế hiện đại theo công thái học. Chất liệu hoàn toàn bằng sợi thủy tinh với lớp phủ Acrylic Lucite cho độ bền cao và sáng bóng.'),
(15, 'Bồn tắm ngâm cao cấp, chất liệu Acrylic', '28500000', 'images/spmoi16.webp', 'bontam', 'Với thiết kế theo công thái học, bồn tắm đặt sàn MW8202-120 của MOWOEN mang đến những phút giây thư giãn tuyệt vời.'),
(16, 'Bồn cầu treo âm tường Mission', '23900000', 'images/spmoi17.webp', 'boncau', 'Giảm trọng lượng sàn 900kg/1 phòng vệ sinh 3m2(do không phải tôn nền). Chống thấm tuyệt đối, Hệ thống xả: Ngang'),
(17, 'Bồn cầu treo tường thông minh', '12000000', 'images/spmoi18.webp', 'boncau', 'Bồn cầu treo tường thông minh KAZOSHI 301 White hiện đang là mẫu bồn cầu treo tường điện tử cao cấp bán chạy nhất tại thương hiệu KAZOSHI Việt Nam.'),
(18, 'Bồn cầu treo tường tét nước âm, thân sứ tròn', '8500000', 'images/spmoi19.webp', 'boncau', 'Là sản phẩm chính hãng mang Thương Hiệu thiết bị vệ sinh, bồn cầu treo tường cao cấp BT-8014 với lớp men cao cấp được phủ Nano siêu mịn loại bỏ hoàn toàn các vấn đề ám ố'),
(19, 'Bồn bán thông minh, cảm ứng đá chân xả nước', '4500000', 'images/spmoi20.webp', 'boncau', 'Sứ nung tráng men nano cao cấp. 1 nút xả chạm tay, 1 nút xả đá chân, 1 gạt xịt rửa '),
(20, 'Sen tắm đồng thau phủ nano xám màn hình led', '2300000', 'images/spmoi21.webp', 'sen', 'Chất liệu : Sản phẩm được đúc trọng lực bằng hợp kim đồng 61% mạ Chrome và Niken. Độ bóng sáng cao và không bị dính két vết bẩn( Đạt tiêu chuẩn Châu Âu cho tỉ lệ vật liệu)'),
(21, 'Sen phím bóng màn hình led xám', '3500000', 'images/spmoi22.webp', 'sen', 'Củ sen được đúc trọng lực bằng đồng 61%, có màn hình led – Tay sen và đài sen lớn được sản xuất từ nhựa ABS chịu nhiệt.');

-- --------------------------------------------------------
CREATE TABLE `tai_khoan_nguoi_dung` (
  `id` int(11) NOT NULL,
  `ho_ten` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `so_dien_thoai` varchar(10) NOT NULL,
  `mat_khau` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `tai_khoan_nguoi_dung` (`id`, `ho_ten`, `email`, `so_dien_thoai`, `mat_khau`) VALUES
(1, 'Vũ Ngọc Ánh', 'ngocanhvu@gmail.com', '0382586626', '123'),
(7, 'Lê Văn Công', 'congle@gmail.com', '0983838688', '123'),
(8, 'Nguyễn Văn A', 'nguyena@gmail.com', '0983838688', '123'),
(9, 'Trần Thị B', 'tranb@gmail.com', '0983838688', '123'),
(10, 'Hoàng Văn A', 'hoangA@gmail.com', '0983838688', '123'),
(11, 'đạt09', 'dat09@gmail.com', '0983838688', '1234'),
(12, 'đạt09', 'dat09@gmail.com', '0983838688', '1234'),
(13, 'duyêntb', 'duyentb@gmail.com', '0983838688', '123'),
(14, 'Bùi Hoàng Nam', 'nambui@gmail.com', '0977373737', '123');

--
ALTER TABLE `chi_tiet_don_hang`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `don_hang`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `san_pham`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `tai_khoan_nguoi_dung`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `chi_tiet_don_hang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

ALTER TABLE `don_hang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

ALTER TABLE `san_pham`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

ALTER TABLE `tai_khoan_nguoi_dung`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

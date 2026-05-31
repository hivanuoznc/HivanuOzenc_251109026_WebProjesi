-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 31 May 2026, 00:28:43
-- Sunucu sürümü: 10.4.32-MariaDB
-- PHP Sürümü: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `proje_odevi_db`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `h_bilet_satislari`
--

CREATE TABLE `h_bilet_satislari` (
  `h_bilet_id` int(11) NOT NULL,
  `h_musteri_adi` varchar(100) NOT NULL,
  `h_konser_id` int(11) NOT NULL,
  `h_alan_secimi` enum('Ön Kısım','Arka Kısım','VIP Kısım') NOT NULL,
  `h_odeme_yontemi` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `h_bilet_satislari`
--

INSERT INTO `h_bilet_satislari` (`h_bilet_id`, `h_musteri_adi`, `h_konser_id`, `h_alan_secimi`, `h_odeme_yontemi`) VALUES
(1, 'hivanu özenç', 1, 'Ön Kısım', 'Papara / Tosla'),
(2, 'ahmet yılmaz', 2, 'Arka Kısım', 'Kredi Kartı'),
(3, 'zeynep demir', 5, 'VIP Kısım', 'Havale/EFT'),
(4, 'caner aydın', 4, 'VIP Kısım', 'Papara / Tosla');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `h_konser_tarihleri`
--

CREATE TABLE `h_konser_tarihleri` (
  `h_id` int(11) NOT NULL,
  `h_konser_yeri` varchar(255) NOT NULL,
  `h_tarih` varchar(100) NOT NULL,
  `h_saat` varchar(50) NOT NULL DEFAULT '20:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `h_konser_tarihleri`
--

INSERT INTO `h_konser_tarihleri` (`h_id`, `h_konser_yeri`, `h_tarih`, `h_saat`) VALUES
(1, 'İstanbul Kongre Merkezi', '15 Ocak 2026', '20:00'),
(2, 'Kocaeli Hayal Kahvesi', '21 Ocak 2026', '19:00'),
(3, 'Ankara Atatürk Orman Çiftliği', '7 Şubat 2026', '19:30'),
(4, 'İzmir Arena', '14 Şubat 2026', '21:00'),
(5, 'Antalya Açıkhava Konser Alanı', '20 Şubat 2026', '20:30'),
(6, 'Bursa Jolly Joker', '25 Şubat 2026', '19:00'),
(7, 'Adana Çukurova Üniversitesi Açık Hava Tiyatrosu', '9 Mart 2026', '20:00'),
(8, 'Denizli Hayal Kahvesi', '16 Mart 2026', '19:30');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `h_kullanicilar`
--

CREATE TABLE `h_kullanicilar` (
  `h_user_id` int(11) NOT NULL,
  `h_ad_soyad` varchar(100) NOT NULL,
  `h_eposta` varchar(150) NOT NULL,
  `h_sifre` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `h_kullanicilar`
--

INSERT INTO `h_kullanicilar` (`h_user_id`, `h_ad_soyad`, `h_eposta`, `h_sifre`) VALUES
(1, 'Ahmet Yılmaz', 'ahmet@gmail.com', '123456'),
(2, 'Zeynep Demir', 'zeynep@hotmail.com', 'password123'),
(3, 'Caner Aydın', 'caner@outlook.com', 'caner2026'),
(4, 'hivanu özenç', 'hivanuoznc@gmail.com', 'h12345');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `h_bilet_satislari`
--
ALTER TABLE `h_bilet_satislari`
  ADD PRIMARY KEY (`h_bilet_id`),
  ADD KEY `h_konser_id` (`h_konser_id`);

--
-- Tablo için indeksler `h_konser_tarihleri`
--
ALTER TABLE `h_konser_tarihleri`
  ADD PRIMARY KEY (`h_id`);

--
-- Tablo için indeksler `h_kullanicilar`
--
ALTER TABLE `h_kullanicilar`
  ADD PRIMARY KEY (`h_user_id`),
  ADD UNIQUE KEY `h_eposta` (`h_eposta`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `h_bilet_satislari`
--
ALTER TABLE `h_bilet_satislari`
  MODIFY `h_bilet_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Tablo için AUTO_INCREMENT değeri `h_konser_tarihleri`
--
ALTER TABLE `h_konser_tarihleri`
  MODIFY `h_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Tablo için AUTO_INCREMENT değeri `h_kullanicilar`
--
ALTER TABLE `h_kullanicilar`
  MODIFY `h_user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `h_bilet_satislari`
--
ALTER TABLE `h_bilet_satislari`
  ADD CONSTRAINT `h_bilet_satislari_ibfk_1` FOREIGN KEY (`h_konser_id`) REFERENCES `h_konser_tarihleri` (`h_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

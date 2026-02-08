-- Çetinkaya Grup Yerel Ticaret Veri Tabanı

-- 1. Ürünlerin tutulduğu ana tabloyu oluşturuyoruz
CREATE TABLE IF NOT EXISTS Urunler (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    urun_adi TEXT NOT NULL,
    fiyat_tl INTEGER NOT NULL,
    stok_durumu TEXT DEFAULT 'Mevcut'
);

-- 2. Şu anki güncel fiyatlarını içeriye giriyoruz
-- Müşteri QR kodu okuttuğunda bu veriler ekrana yansıyacak
INSERT INTO Urunler (urun_adi, fiyat_tl) VALUES 
('Yoğurt', 100),
('Beyaz Çökelek', 250),
('Turuncu Çökelek', 500),
('Tereyağı', 500),
('Bazlama', 50),
('Börek', 70);
-- 3. Sipariş takibi yapmak istersen bu tabloyu da kullanabilirsin
CREATE TABLE IF NOT EXISTS Siparisler (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    musteri_notu TEXT,
    tarih DATETIME DEFAULT CURRENT_TIMESTAMP
);
const express = require('express');
const session = require('express-session');
const path = require('path');
const db = require('./db'); 

const app = express();

app.use(express.urlencoded({ extended: true }));
app.use(express.json());

app.use(session({
    secret: 'hivanu_ozel_anahtar_2026',
    resave: false,
    saveUninitialized: true
}));

app.use(express.static(path.join(__dirname, 'h-genel')));

// get ile konser tarihlerini çekme
app.get('/api/251109026/konserler', async function(req, res) {
    try {
        const [satirlar] = await db.query('SELECT * FROM h_konser_tarihleri');
        res.json({ basarili: true, veri: satirlar });
    } catch (h_hata) {
        res.status(500).json({ basarili: false, mesaj: "Veritabanı hatası." });
    }
});

// 2. SATIN ALMA: BİLET SATIN ALMA (POST)
app.post('/api/251109026/bilet-satinal', async function(req, res) {
    try {
        const { h_musteri_ad, h_konser_id, h_bilet_turu, h_odeme_yontemi } = req.body;
        
        const sorgu = 'INSERT INTO h_bilet_satislari (h_musteri_adi, h_konser_id, h_alan_secimi, h_odeme_yontemi) VALUES (?, ?, ?, ?)';
        await db.query(sorgu, [h_musteri_ad, h_konser_id, h_bilet_turu, h_odeme_yontemi]);

        res.status(201).json({
            basarili: true,
            mesaj: "Bilet satın alma işleminiz phpMyAdmin'e başarıyla kaydedilmiştir!"
        });
    } catch (h_hata) {
        res.status(500).json({ basarili: false, mesaj: "Satın alma gerçekleştirilemedi." });
    }
});

// 3. RAPORLAMA: SATILAN BİLETLERİN RAPORLANMASI (GET)
app.get('/api/251109026/raporlar', async function(req, res) {
    try {
        const sorgu = `
            SELECT b.h_bilet_id, b.h_musteri_adi, b.h_alan_secimi, b.h_odeme_yontemi, k.h_konser_yeri, k.h_tarih 
            FROM h_bilet_satislari b 
            INNER JOIN h_konser_tarihleri k ON b.h_konser_id = k.h_id
        `;
        const [h_biletler] = await db.query(sorgu);
        
        res.json({
            basarili: true,
            toplam_satilan_bilet: h_biletler.length,
            yeni_bilet_alanlar_listesi: h_biletler
        });
    } catch (h_hata) {
        res.status(500).json({ basarili: false, mesaj: "Rapor alınamadı." });
    }
});

// 4. BİLET İPTALİ: BİLET KAYDI SİLME (DELETE)
app.delete('/api/251109026/bilet-iptal/:id', async function(req, res) {
    try {
        let id = parseInt(req.params.id);
        const [sonuc] = await db.query('DELETE FROM h_bilet_satislari WHERE h_bilet_id = ?', [id]);

        if (sonuc.affectedRows > 0) {
            res.json({ basarili: true, mesaj: "Bilet kaydı phpMyAdmin'den başarıyla silindi ve iptal edildi." });
        } else {
            res.status(404).json({ basarili: false, mesaj: "İptal edilmek istenen bilet bulunamadı." });
        }
    } catch (h_hata) {
        res.status(500).json({ basarili: false, mesaj: "İşlem başarısız." });
    }
});

const PORT = 3000;
app.listen(PORT, () => {
    console.log(`Sunucu http://localhost:${PORT} adresinde veritabanı bağlantısıyla aktif!`);
});
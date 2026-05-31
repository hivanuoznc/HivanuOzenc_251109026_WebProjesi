#  Web Tabanlı Proje Ödevi

Bu repo, bilgisayar programcılığı dersi kapsamında geliştirilen, dinamik ve veritabanı entegrasyonuna sahip bir web projesini içermektedir. Proje; kullanıcı etkileşimi, dinamik veri yönetimi ve ilişkisel veritabanı mimarisini uygulamalı olarak göstermek amacıyla tasarlanmıştır.

---

##  Kullanılan Teknolojiler

Projenin geliştirilme sürecinde aşağıdaki teknolojilerden yararlanılmıştır:
* **Frontend:** HTML5, CSS3, JavaScript (ES6+)
* **Backend:** Node.js (Express frameworkü ile yapılandırılmıştır)
* **Veritabanı:** MySQL (İlişkisel veritabanı yönetimi için)

---

##  Proje Dosya Yapısı

* `kayit.html`: Kullanıcı arayüzünü ve kayıt formunu barındıran ana HTML dosyası.
* `style.css`: Projenin görsel tasarımını, düzenini ve modern arayüz estetiğini sağlayan stil dosyası.
* `package.json` & `package-lock.json`: Node.js bağımlılıklarını ve proje meta verilerini yöneten yapılandırma dosyaları.
* `proje_odevi_db.sql`: Veritabanı tablolarını, şemasını ve örnek verileri içeren SQL script dosyası.

---

##  Yerel Kurulum ve Çalıştırma Adımları

Projenin yerel bilgisayarda (localhost) sorunsuz çalıştırılabilmesi için aşağıdaki adımların sırasıyla takip edilmesi gerekmektedir:

### 1. Veritabanının İçe Aktarılması
1. Bilgisayarınızda **XAMPP** kontrol panelini açın ve **Apache** ile **MySQL** servislerini başlatın.
2. Tarayıcınızdan `http://localhost/phpmyadmin` adresine gidin.
3. Yeni bir veritabanı oluşturun.
4. Üst menüde yer alan **"İçe Aktar" (Import)** sekmesine tıklayarak repoda bulunan `proje_odevi_db.sql` dosyasını seçin ve yükleyin.

### 2. Bağımlılıkların Kurulması ve Sunucunun Başlatılması
1. Proje ana dizininde bir terminal (komut satırı) açın.
2. Gerekli kütüphaneleri yüklemek için şu komutu çalıştırın:
```bash
   npm install

# Otel Rezervasyon ve Konaklama Yönetim Sistemi – Proje Raporu

**Öğrenci:** Sudenaz Koçak (445900)  
**Ders:** Veritabanı Yönetim Sistemleri  
**Teknolojiler:** Java Spring Boot, MySQL, HTML/CSS/JS, Maven  

---

## 1. Veritabanı Tasarımı ve Normalizasyon (3NF)

Sistem; oda yönetimi, sezonluk fiyatlandırma, misafir ve personel kayıtları, rezervasyon, konaklama (check-in/check-out), ek hizmetler, ödeme, temizlik takibi ve işlem loglama süreçlerini kapsayacak şekilde **13 ilişkisel tablo** ile tasarlanmıştır:

* `oda_tipleri`, `odalar`, `sezon_fiyatlari`
* `misafirler`, `kullanicilar`, `personeller`
* `rezervasyonlar`, `konaklamalar`, `ek_hizmetler`, `konaklama_hizmetleri`
* `odemeler`, `temizlik_kayitlari`, `islem_loglari`

**3NF (Üçüncü Normal Form) Uyumu:**
* **1NF:** Tüm sütunlar atomik değerler içerir, tekrarlayan gruplar yoktur.
* **2NF:** Tüm tablolar tekil `id` (PK) kullanır; anahtar olmayan tüm sütunlar birincil anahtara tam bağımlıdır.
* **3NF:** Geçişli bağımlılıklar ayrıştırılmıştır (örneğin oda tipine ait fiyat/kapasite bilgisi `odalar` yerine `oda_tipleri` tablosunda, sezonluk fiyatlar `sezon_fiyatlari` tablosunda, ek hizmet detayları `ek_hizmetler` tablosunda tutulur).

### ER Diyagramı
![ER Diyagramı](database/er-diyagrami.png)

---

## 2. Zorunlu Veritabanı Nesneleri

Veritabanı betiği (`database/otel_rezervasyon.sql`) aşağıdaki nesneleri ve örnek test verilerini (20+ oda, 50+ misafir, 200+ rezervasyon) içermektedir:

### Tetikleyiciler (Triggers)
* `trg_cakisan_rezervasyon_engelle`: Aynı oda için tarih aralığı çakışan yeni rezervasyon eklenmesini veritabanı seviyesinde engeller.
* `trg_checkin_oda_dolu`: Check-in yapıldığında ilgili odanın durumunu otomatik olarak `DOLU` yapar.
* `trg_checkout_oda_temizlikte` / `trig_checkout_temizlik`: Check-out yapıldığında oda durumunu `TEMIZLIKTE` olarak günceller ve temizlik sürecini tetikler.
* `trg_log_rezervasyon_ekle`, `trg_rezervasyon_eklendiginde`, `trg_rezervasyon_iptal`: Rezervasyon işlemlerini `islem_loglari` tablosuna kaydeder.

### Saklı Yordamlar (Stored Procedures)
* `sp_bos_odalar_getir` (`sp_bos_odalari_getir`): Verilen tarih aralığı ve oda tipine göre müsait odaları listeler.
* `sp_toplam_tutar_hesapla`: Konaklamanın sezon fiyatları ve ek hizmetler dahil toplam tutarını hesaplar.
* `sp_aylik_rapor`: Aylık doluluk oranı ve toplam gelir raporunu üretir.
* `sp_checkout_islemi` / `prc_checkout_yap`: Check-out işlemini tek bir **TRANSACTION** içinde yürütür (konaklama kapatılır, ödeme kaydedilir, oda durumu güncellenir; hata durumunda tüm adımlar `ROLLBACK` ile geri alınır).

### Görünümler (Views)
* `vw_bugun_giris_cikis_yapanlar`: Günlük giriş ve çıkış yapacak misafirleri listeler.
* `vw_oda_durum_ve_temizlik`: Oda bazında güncel durumu ve son temizlik tarihini gösterir.

---

## 3. İndeksleme ve Performans Karşılaştırması

Sık sorgulanan sütunlara aşağıdaki indeksler tanımlanmıştır:
* `idx_rezervasyon_tarih` → `rezervasyonlar(giris_tarihi, cikis_tarihi)`
* `idx_oda_numarasi` → `odalar(oda_numarasi)`
* `idx_misafir_eposta` → `misafirler(e_posta)`

MySQL `SET profiling = 1; SHOW PROFILES;` ile yapılan ölçüm sonuçları:

| Sorgu | İndekssiz Süre (sn) | İndeksli Süre (sn) | Performans Farkı |
| :--- | :---: | :---: | :---: |
| `SELECT * FROM odalar WHERE oda_numarasi = '215'` | 0.00059525 | 0.00043250 | **%27,3 daha hızlı** |
| `SELECT * FROM misafirler WHERE e_posta = 'misafir42@ornek.com'` | 0.00064775 | 0.00046650 | **%28,0 daha hızlı** |
| `SELECT * FROM rezervasyonlar WHERE giris_tarihi BETWEEN '2023-06-01' AND '2023-12-31'` | 0.00122950 | 0.00144575 | Geniş tarih aralığı ve küçük veri setinde tam tablo taramasıyla benzer süre |

*Değerlendirme:* Nokta aramalarda (`oda_numarasi`, `e_posta`) B-Tree indeks kullanımı sorgu süresini yaklaşık %27–28 oranında azaltmıştır. Geniş tarih aralığı sorgusunda ise mevcut satır sayısının az olması nedeniyle indeks maliyetiyle tam tarama süresi birbirine yakın çıkmıştır; veri hacmi büyüdükçe indeks avantajı belirginleşmektedir.

---

## 4. Uygulama Mimarisi ve Güvenlik

* **Katmanlı Mimari:** `Entity`, `Repository`, `Service`, `Controller` katmanları ayrıştırılmıştır.
* **Güvenlik:** Veritabanı şifresi kaynak koddan kaldırılarak `application.properties` içinde `${DB_PASSWORD}` ortam değişkenine taşınmıştır.
* **Arayüz:** Misafir, resepsiyon ve yönetici ekranları (`ana-sayfa.html`, `musteri-paneli.html`, `musteri-rezervasyon.html`, `rezervasyon-yap.html`, `rezervasyon-listesi.html`, `misafir-ekle.html`, `personel-listesi.html`, `gelir-raporu.html`, `login.html`) `src/main/resources/static/` altında yer almaktadır.

---

## 5. Test Senaryoları

1. **Çakışan Rezervasyon Testi:** Aynı oda ve çakışan tarih aralığıyla gönderilen ikinci rezervasyon isteği `trg_cakisan_rezervasyon_engelle` tetikleyicisi tarafından reddedilmiştir.
2. **Check-in / Check-out ve Trigger Testi:** Check-in sonrası oda durumu `DOLU`, check-out sonrası `TEMIZLIKTE` olarak güncellenmiş ve `islem_loglari` tablosuna kayıt düşülmüştür.
3. **Transaction (ROLLBACK) Testi:** Check-out prosedüründe geçersiz/hatalı adım simüle edildiğinde ödeme ve oda durumu değişikliklerinin tamamı `ROLLBACK` ile geri alınmıştır.
4. **API Testi:** REST API uç noktaları (`/api/odalar`, `/api/misafirler`, `/api/rezervasyonlar`, `/api/personeller`, `/api/odemeler`) test edilmiştir.
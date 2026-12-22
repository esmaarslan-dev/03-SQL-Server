# Proje 2: Kurumsal Stok ve Müşteri Veritabanı (SQL Server)

## 1. Girdi - İşlem - Çıktı (IPO) Tablosu

| Girdiler (Input) | İşlemler (Process) | Çıktılar (Output) |
| :--- | :--- | :--- |
| Müşteri bilgileri (Ad, şehir)<br>Ürün bilgileri (Ad, Fiyat, Stok)<br>Sipariş bilgisi (MüşteriID, ÜrünID,Adet) | 1. 'KurumsalStokDB' veritabanını oluştur.<br>2. 'PRIMARY KEY', 'FOREIGN KEY' ve 'CHECK' kurallarıyla 2 tabloyu kur.<br>3. Örnek kayıtları 'INSERT' ile ekle.<br>4. 'INNER JOIN' ile tabloları birleştir ve toplam tutarı hesapla. | İlişkisel veritabanı tabloları ve <br>Müşteri bazlı detaylı sipariş raporu |

## 2. Türkçe Sözde Kod (Pseudocode)
1. BAŞLA
2. 'KurumsalStokDB' adında yeni bir veritabanı oluştur ve aktif et.
3. 'Musteriler' tablosunu oluştur ('MusteriID' otomatik artan birincil anahtar).
4. 'Urunler' tablosunu oluştur('Fiyat > 0' ve 'StokAdedi >= 0' kontrolü ile).
5. 'Siparisler' tablosunu oluştur ('MusteriID' ve 'UrunID' yabancı anahtar bağlantılarıyla).
6. Tablolara örnek müşteri, ürün ve sipariş verilerini ekle.
7. 'Musteriler', 'Urunler' ve 'Siparisler' tablolarını 'INNER JOIN' ile birleştirerek toplam sipariş tutarını ('Adet * BirimFiyat') listele.
8. BİTİR

## 3. Mermaid Varlık-İlişki (ER) ve Akış Diyagramı
'''mermaid
erDiagram
MUSTERILER ||--o{ SIPARISLER : "verir"
URUNLER ||--o{ SIPARISLER : "icerir"
MUSTERILER {
    int MusteriID PK
    nvarchar AdSoyad
    nvarchar Sehir
    datetime KayitTarihi
}
URUNLER {
    int SiparisID PK
    nvarchar UrunAdi
    decimal BirimFiyat
    int StokAdedi
}
SIPARISLER {
    int SiparisID PK
    int MusteriID FK
    int UrunID FK
    int SiparisAdedi
    datetime SiparisTarihi
}
'''
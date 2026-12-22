-- 1. Veritabanini olusturuyoruz ve aktif hale getiriyoruz
CREATE DATABASE KurumsalStokDB;
GO 
USE KurumsalStokDB;
GO 

-- 2. Musteriler Tablosu
CREATE TABLE Musteriler (
    MusteriID INT IDENTITY(1,1) PRIMARY KEY,
    AdSoyad NVARCHAR(100) NOT NULL,
    Sehir NVARCHAR(50) NOT NULL,
    KayitTarihi DATETIME DEFAULT GETDATE()
);

-- 3. Urunler Tablosu 
CREATE TABLE URUNLER (
  UrunID INT IDENTITY(1,1) PRIMARY KEY,
  UrunAdi NVARCHAR(100) NOT NULL,
  BirimFiyat DECIMAL(10, 2) NOT NULL CHECK (BirimFiyat > 0),
  StokAdedi INT NOT NULL CHECK (StokAdedi >= 0)  
);

CREATE TABLE Siparisler (
    SiparisID INT IDENTITY(1,1) PRIMARY KEY,
    MusteriID INT NOT NULL FOREIGN KEY REFERENCES Musteriler(MusteriID),
    UrunID INT NOT NULL FOREIGN KEY REFERENCES Urunler(UrunID),
    SiparisAdedi INT NOT NULL CHECK (SiparisAdedi > 0),
    SiparisTarihi DATETIME DEFAULT GETDATE()
);
GO

INSERT INTO Musteriler (AdSoyad, Sehir) VALUES (N 'Ayşe Demir', N 'Ankara');
INSERT INTO Urunler (UrunAdi, BirimFiyat, StokAdedi) VALUES (N 'Mekanik Klavye', 1500.00, 25);
INSERT INTO Siparisler (MusteriID, UrunID, SiparisAdedi) VALUES (1, 1, 2);
GO

SELECT 
    M.AdSoyad AS Musteri,
    U.UrunAdi As Urun,
    S.SiparisAdedi AS Adet,
    U.BirimFiyat * S.SiparisAdedi AS ToplamTutar
FROM Siparisler S
INNER JOIN Musteriler M ON S.MusteriID = M.MusteriID
INNER JOIN Urunler U ON  S.UrunID = U.UrunID;
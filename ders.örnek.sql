--26.10.2026 DERSİ

--new query cntrl n ile yeni sayfa
sql --yapısal sorgulama dilidir
master -- veritabanlarında hangisinde çalışacaksan onu seç
object --den tablolar oluşturulanlar vs görünür
--kodu yazıyorsun sonrasında üstten execute yapısal


--ÖRNEKLERDEN SONRA HER SEFERİNDE REFRESH YAP!!!


-- tek satırlık için
/* birden fazla satır içindir */

--SQL Yaspısal Sorgulama Dili--

Yapısal olarak sql komutları 3 e ayrılır.

--1- DDl (Data definition language - veri tanımlama dili)
CREATE - ALTER -DROP

--2- dml (DATA MANİPUATİON - VERİ İŞLEME DİLİ)
Select - Insert - Update - Delete 

--3- DCL (Data control l. - veri kontrol dili)
Revoke - Grant - Deny

--1- CREATE komutu--- 
hem veri tabanı hem tablo oluşturmak için kullanılır.

--a) database oluşturma
create database veritabanı_adi
ON
Primary(Name=dosya_adi,
filename=fiziki_dosya_adi, --.mdf dosya
size=dosya_boyutu,
maxize=maksimum_dosya_boyutu,
filegrowth=dosya_artış_miktarı) --boyutlarda defaul birim MB

LOG ON 
Primary(Name=dosya_adi,
filename=fiziki_dosya_adi, --.ldf dosya
size=dosya_boyutu,
maxize=maksimum_dosya_boyutu,
filegrowth=dosya_artış_miktarı)


--Örnek 1:
create database deneme   /*satırı seç f5 altta sonlandı mesajı al sonra 
refresh attı anlamadım 
database new database tıkla isim ver deneme 1 */


--Örnek 2:
/* c  sürücüüsünde doğrudan atma yetkin yok
 d olsa daha iyi klasör açıp  C:\Veritabanı */

create database kutuphane 
ON
(name=1kutuphane_dat, 
filename='d:\utuphane.mdf', --c:/db/kutuphane.mdf
size =10,
maxsize=50MB,
file growth=5) 
LOG ON
(name='kutuphane_log',
filename='d:\utuphane.mdf',
size =10,
maxsize=50MB,
file growth=5)


--b) Tablo OLuşturma

create table tablo_adi(
sütun1 veritipi1,
sütun2 veritipi2,
    ...
    ...
sütunN veritipiN)


 --Örnek 3:
use deneme -- tek sefere mahsus

create table personel (
    pers_id int not null,
    adi varchar(25),
    soyad varchar(30) )


--Örnek 4:
create table ogrenci(
ogr_no int Primary Key, --not null gerek yok zaten pk
ad_soyad varchar(40),
yas tinyint)


--Örnek 5:
cretae table personel2(
pers_id int,
ad_soyad varchar(50),
sehir varchar(15),
unique(pers_id) ) --pk yerine unique yazdık.


--Örnek 6:
cretae table ogrenci2(
ogr_no int identity(1,3) not null, --1:sed --3:increment
ad varchar(25),
soyad varchar(30),
bolum nchar(50) DEFAULT 'Bilgisayar' ) --DEFAULT veri girişi yapılmaz kendiliğinden değer yazılır.


--Örnek 7:
create table notlar(
ogr_no int not null,
ders_kodu char(7) not null,
vize tinyint,
final tinyint,
constraint birlesikPK Primary Key (ogr_no,ders_kodu) )


--Örnek 8:
create table notlar2(
ogr_no int,
ders_kodu varchar(7),
vize tinyint CHECK (vize<=100),
final tinyint CHECK (final<=100) )


--Örnek 9:
create table odeme(
id int,
bursiyer varchar(50),
burs int,
constraint chkburs CHECK (burs>=1000 and burs<=5000) )


--2.11.2026 DERSİ

--IN, NOT IN, LIKE Kullanımı--
IN ifadesi yerine OR,
NOT IN ifadesi yerine de AND

--Örnekler:
...WHERE ID IN (1,2,3) --> ...WHERE ID=1 OR ID=2 OR ID=3 karşılığı bu.
...WHERE ID NOT IN (1,2,3) --> ...WHERE ID<>1 AND ID<>2 AND ID<>3 karşılığı bu.

--LIKE
% (yüzde işareti) --> birden fazla karakteri gösterir/ifade eder-hiç olmayadabilir.
_ (alt çizgi) --1bir tek karakteri gösterir.
[HARF] -->harfin kendisini gösterir. tek karaktrerdir.
[^HARF] --> bu yazılan harfin dışındakiler/haricindekiler.
[A-Z] --> a ile z arasındaki bir karakter anlamındadır.

--Örnekler 10:
ÖRN:  LIKE '%T'    --> sonu T ile biten/bitenler
ÖRN:  LIKE '%T%'   --> içinde T olanlar
ÖRN:  LIKE '_G%'   --> ikinci karakteri/harfi G olanlar
ÖRN:  LIKE '__N'   --> üç harfli ve üçüncü harfi N olanlar
ÖRN:  LIKE '[SA]%' --> ilk karakteri S veya A olanlar
ÖRN:  LIKE '%[B-K]'--> son karakteri B ile K arasında olanlar - B ve K dahil
ÖRN:  LIKE '[2-8][4-7]' --> ilk karakteri 2-8 arasında olan, 
                        --> ikinci(SON) karakteri 4-7 arasında olanlar
ÖRN:  LIKE '[^B-N][^MOZ][A-K]' 
1.karakteri B ile N arasında olmayacak
2.karakteri M,O veya Z olmayacak
3.karakter (SON) a ile K arasında olacak

--Örnek 11:
create table urunler(
urun_kodu varchar(4) not null,
urun_adi varchar(25) not null,
constraint chkkod CHECK (urun_kodu IN('A089','A090','A011','A111')
OR urun_kodu LIKE 'A0[0-9][0-9]') )

ürün kodu: a089, a090, a011, a111 VEYA A900-A999

--Örnek 12:
create table ogrenci(
ogr_no int PRIMARY KEY,
ad varchar(50) not null,
soyad varchar(50),
adres varchar(255),
telefon char(11),
email varchar(100) )

create table kitap(
kitap_no int primary key,
kitap_adi varchar(100),
basim_yili int not null,
yazar varchar(100),
fiyat int,
constraint chk_fiyat CHECK (fiyat>=0 AND fiyat<=5000),
yayin_tarihi smalldatetime,
constraint chk_basimyili CHECK (basim_yili BETWEEN 1900 AND 2026) )

create table odunc(
ogr_no int not null,
kitap_no int not null,
alis_tarihi smalldatetime,
constraint fk_ogrno FOREIGN KEY (ogr_no) REFERENCES ogrenci(ogr_no),
constraint fk_kitapno FOREIGN KEY (kitap_no) REFERENCES kitap(kitap_no),
constraint pk_odunc PRIMARY KEY (ogr_no, kitap_no) )

--Örnek 13:
create table odunc(
...
...
constraint fk_ogrno FOREIGN KEY (ogr_no) REFERENCES ogrenci(ogr_no)
ON DELETE CASCADE ON UPDATE CASCADE,
constraint fk_kitapno FOREIGN KEY (kitap_no REFERENCES kitap(kitap_no)
ON DELETE CASCADE ON UPDATE CASCADE,
..
..)

--23.11.2026 dersi

--ALTER ile veritabanı nesnelerinin özelliklerini değiştirme--
--1- Tabloya sonradan sütun eklemek:
Alter table tabloadı ADD sütunadı özellik 

--Örnek 14:
create table personel(
pers_id int not null,
ad varchar(25),
soyad varchar(35),
sehir varchar(25),
mail varchar(100),
maas int check (maas>0) )

ALTER TABLE personel ADD yas int 

--2- Tablodan sütun silmek:
alter table tabloadı drop column sütunadı

--Örnek 15:
ALTER TABLE personel DROP COLUMN yas

--3- Tablo sütun özelliklerini değiştirmek için:
alter table tabloadı alter column sütunadı özellik

--Örnek 16:
ALTER TABLE personel ALTER COLUMN sehir char(15)

--Örnek 17:
ALTER TABLE personel ADD yas int

alter table personel ADD CHECK (yas>18)

--aşağıdakilerden  hangisinde maaş sütunu int şeklinde çevrilmiştir yada bunu yapan sql ifadesi hangisinde doğru
--aşağıdakilerden hangisi sql sorgusu sonucu ne olur vs vs 
--kayıttan tekrar bak!

--Örnek 18:
alter table personel drop chkmaas 

alter table personel alter column maas MONEY 

alter table personel add constraint chkmaas check (maas>=5000 AND maas<=150000)

--DROP ile DB veya tablo silme--
Alter drop: db nesnelerinin özelliklerini silmek için..
Drop: db nesnesi (tablolar  veya db) silmek için..
Truncade: verileri silmek için (en garantili silme)
Delete: verileri silmek için

--Örnek 19:
drop table gecici --geçici isimli tabloyu siler

--Örnek 20:
drop database xyz --xyz isimli db silinir

--DML (Veri işleme dili) Komutları--
select - insert - update - delete

--SELECT ile listeleme--
select sütunadı veya * from tabloadı where koşul

--Örnek 21:
select * from personel

-- NOT:select örneklerinin devamı için Örnek x ve sonrasına bak

--INSERT ile veri girişi--
insert into tabloadı values (değer1, deper2,.... değerN)

insert into tabloadı(sütun1, sütun5... sütunN) values
(değer1,değer5..değerN)

--Örnek 22:
insert into personel
values(1,'Erdem','Tolga','Van','etolga@gmail.com',15000,30)

select * from personel 

--Örnek 23:
insert into personel (pers_id,ad,maas)
values (2,'Yiğithan',40000)

--Örnek 24:
insert into personel (pers_id,ad,soyad,sehir,maas)
values (27, 'Ecrin','Kazıcı','Manisa',17000)

--UPDATE İLE VERİ GÜNCELLEME---
UPDATE tabloadı set sütun1=değer1, sütun3=değer3...
sütunN=değerN where koşul 

--Örnek 25:
update personel set sehir='Bingöl' where pers_id=1

select * from personel 

--Örnek 26:
update perosnel set ad='Hakkı', soyad='Bulut'
where maas<=20000

--Örnek 27:
update personal SET soyad = 'deneme'
where yas IS NULL;


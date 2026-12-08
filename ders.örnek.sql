--26.10.2026 DERSİ

--new query cntrl n ile yeni sayfa
sql --yapısal sorgulama dilidir
master -- veritabanlarında hangisinde çalışacaksan onu seç
object --den tablolar oluşturulanlar vs görünür
-- f5 sorguyu çalıştırır.
--kodu yazıyorsun sonrasında üstten execute yap

--ÖRNEKLERDEN SONRA HER SEFERİNDE REFRESH YAP!!!

-- tek satırlık için
/* birden fazla satır içindir */

--SQL Yaspısal Sorgulama Dili--

Yapısal olarak sql komutları 3 e ayrılır.

--1- DDL (Data definition language - veri tanımlama dili)
tabloları oluşturur değiştirir ve silmek için kullanılır.
CREATE - ALTER -DROP

--2- DML (DATA MANİPUATİON - VERİ İŞLEME DİLİ)
tablodaki verileri listelemek eklemek günceller ve silmek için kullanılır.
Select - Insert - Update - Delete 

--3- DCL (Data control l. - veri kontrol dili)
kullanıcılara yetki verme yetki kaldırma veya erişimi engellemek için kullanılır. 
Revoke - Grant - Deny

/*
- DDL = Yapıyı oluşturur ve değiştirir.
- DML = Verilerle işlem yapar.
- DCL = Yetkileri düzenler.
*/

--1- CREATE komutu--- 
hem veri tabanı hem tablo oluşturmak için kullanılır.

--a) database oluşturma
create database veritabanı_adi --yeni bir veritabanı oluşturur. 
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
/*
c  sürücüüsünde doğrudan atma yetkin yok
d olsa daha iyi klasör açıp  C:\Veritabanı 
*/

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


/* 
ON	Veri dosyasının özelliklerini belirtir.
PRIMARY	Ana veri dosyasını belirtir.
NAME	Dosyanın mantıksal adıdır.
FILENAME	Dosyanın fiziksel konumudur.
SIZE	Başlangıç boyutudur.
MAXSIZE	Ulaşabileceği maksimum boyuttur.
FILEGROWTH	Dosyanın büyüme miktarıdır.
LOG ON	İşlem kayıt dosyasının özelliklerini belirtir.  
*/


-- .mdf → Veritabanının ana veri dosyası.
-- .ldf → İşlem günlüğü (log) dosyası.

--b) Tablo OLuşturma

create table tablo_adi(
sütun1 veritipi1,
sütun2 veritipi2,
    ...
    ...
sütunN veritipiN)
--belirtilen sütunlara sahip ynei bir tablo oluşturur.

 --Örnek 3:
use deneme -- tek sefere mahsus

create table personel (
    pers_id int not null,
    adi varchar(25),
    soyad varchar(30) )
--personel iismli tablo oluşturur.
--pers_id sütunu boş bırakılamaz.
--adi en fazla 25 karakter tutar.
--soyad en fazla 30 karakter tutar.


/*
INT	Tam sayı
TINYINT	0–255 arasındaki tam sayılar
VARCHAR(25)	En fazla 25 karakterlik metin
CHAR(11)	Sabit uzunlukta 11 karakter
NCHAR(50)	Unicode, sabit uzunlukta metin
SMALLDATETIME	Tarih ve saat
MONEY	Para değerleri
*/

--Örnek 4:
create table ogrenci(
ogr_no int Primary Key, --not null gerek yok zaten pk
ad_soyad varchar(40),
yas tinyint)
--öğrenci numarası, adı soyadı ve yaş bilgilerini tutar.

--Örnek:
pers_id INT NOT NULL
-- pers_id sütununa mutlaka değer girilmelidir.

--Örnek 5:
cretae table personel2(
pers_id int,
ad_soyad varchar(50),
sehir varchar(15),
unique(pers_id) ) --pk yerine unique yazdık.
---- pers_id değerlerinin tekrarlanmasını engeller.

--Örnek:
CREATE TABLE ogrenci (
    ogr_no INT PRIMARY KEY,
    ad_soyad VARCHAR(50)
);
-- ogr_no her öğrenci için benzersiz olmalıdır.

--Örnek 6:
cretae table ogrenci2(
ogr_no int identity(1,3) not null, --1:sed --3:increment
ad varchar(25),
soyad varchar(30),
bolum nchar(50) DEFAULT 'Bilgisayar' ) --DEFAULT veri girişi yapılmaz kendiliğinden değer yazılır.
---- pers_id değerlerinin tekrarlanmasını engeller.

/*
- PRIMARY KEY: Tekrarlanamaz ve NULL olamaz.
- UNIQUE: Tekrarlanamaz; SQL Server'da UNIQUE sütun bir NULL değeri kabul edebilir.
*/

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
NOT IN ifadesi yerine de AND kullanılabilir

--Örnekler:
...WHERE ID IN (1,2,3) --> ...WHERE ID=1 OR ID=2 OR ID=3 karşılığı bu.
...WHERE ID NOT IN (1,2,3) --> ...WHERE ID<>1 AND ID<>2 AND ID<>3 karşılığı bu.

--LIKE
% (yüzde işareti) --> birden fazla karakteri gösterir/ifade eder-hiç olmayadabilir.
_ (alt çizgi) --1bir tek karakteri gösterir.
[HARF] --> harfin kendisini gösterir. tek karaktrerdir.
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

--30.11.2026 dersi--

--Örnek 28:
select * from customers
update customers set city='Mardin' where customerID like '%v'

--Örnek 29:
pastalcode 280 ile başlayan veya country Mexico olanların
contacttname alanını kendi ismimizle güncelleyelim 

update customers set contancname='Ali Osman'
where postalcode like '280%' OR country='Mexico'

select * from customers 

--::-- DELETE ve TRUNCATE ile veri silme işlemi --::--
delete from tabloadı where koşul

--Örnek 30:
delete from customers where contactname='Ali Osman'

--Örnek 31:
delete from personel  --personel tablosundaki tüm veriler silinir

--Örnek 32:
truncate table personel  --personel tablosundaki tüm veriler silinir

--::-- DCL (veri kontrol dili) Komutları --::--
REVOKE - GRANT - DENY 

GRANT : kullanıcık-nın kayıt yapmasına ve SQL komutlarını çalıştırmasına izin verir
DENY : kullanıcıyı kısıtlar 
REVOKE : izin ve kısıtlamaları kaldırır - iptal eder

GRANT {ALL veya izin/izinler} ON {izin alanı} TO {kullanıcı/kullanıcılar}
-- ON ifadesi tablo için kullanılır
-- veritabanı düzeyinde işlem yapmak için TO ifadesi yeterlidir

veritabanı için: create database, create table, backup database, create wiew
tablo için: select, insert. update, delete 
yordam için: execute 

--Örnek 33:
grant select, update ON musteri TO ecrin

grant ALL ON kiralama TO rabia, yavuz

grant create database TO mehmet, emin, berfin

--Örnek 34:
deny create table To mustafa, ali, gül, hasan

--Örnek 35:
revoke update on musteri from fatih 

revoke ALL from selman, furkan, meryem 

--::-- Server seviyesi roller --::--
buldkadmin
dbcreator
diskadmin
...
--::--Database seviyesi roller --::--
dw_owner
...
--::-- Select ile listeleme işlemleri --::--

--Örnek 36:
select * from orders 

--Örnek 37:
select orderID, shipcity, shipvia from orders 

--Örnek 38:
select * from orders where customerID LIKE '%aa'

--Örnek 39:
select employeeID, shipaddress from orders
where employeeID>7

--Örnek 40:
select orderID, shipregion, shipname
from orders
where orderID > 10300 and orderID < 10400;

>= yerine between de kullanılabilir eşit anlamına geliyor.

--Örnek 41:
orders tablosunda shipcountry Brazil olanları listele

select * from orders
where shipcountry='Brazil'
VEYA
select * from orders where shipcountry LIKE 'Brazil'
VEYA
select * from orders where shipcountry IN ('Brazil')

--Örnek 42:
shipcountry Italy olmayanların country ve city sütunlarını listele

select ShipCity from orders where ShipCountry not like 'Italy'
veya
select ShipCity from orders where not ShipCountry like 'Italy'
veya
select ShipCity from orders where shipcountry not in ('Italy')
veya
select ShipCity from orders where not shipcountry in ('Italy')
veya
select shipcity from orders where ShipCountry!= 'Italy'
veya
select shipcity from orders where ShipCountry<>'Italy'

--bunların hepsi aynı sonucu verir .

--7.12.2026 dersi--

--Örnek 43:
city sütununda Madrid veya Portland yazanların customerID, 
city ve Region sütunlarını listeleme

select customerID, city, Region  from customers
where city = 'Madrid' or city = 'Portland'
veya
select customerID, city, region from customers 
where city in ('Madrid', 'Portland')
veya
select customerID, city, region from customers 
where city LIKE 'Madrid' OR city LIKE 'Portland'

/* 
sınavda aşağıdakilerden hangisi bu söylediğimiz işi yapar şeklinde 
şıklarda madrid ve portland arasına virgül yerine or koyar hatalı olur
where yanına city yazmak yerine select in yanına yazıp ,
select yanına yazılanları where nin yanına yazarmış şıklarda 
in like kullanımı vs de soracak !!  
*/

--Örnek 44:
orders tablosunda costomerID 2. harfi A olanlar veya
shipname için EN ifadesi geçenleri listeleme

select * from orders where customerID LIKE '_A%' OR shipname LIKE '%EN%'

/* 
%EN% kelimenin herhangi bir yerinde en geçenleri listeler tam ortası vs değil başında ortasında sonunda da olabilir
_A% ikinci harfi a olanlar büyük küçük harf farketmez burada sınır yok
_a aynı şey değil 2. harfi a ve 2 harfli olacak şıklarda bunu da koyar dikkat!  
*/

--Örnek 45:
freight 15 ve altında olanlar veya shipregion
NULL olanların bu iki sütunu listeleme

select freight, shipregion from orders 
where freight<=15 OR shipregion is NULL

--Örnek 46:
orders tablosunda orderId 10300 ve üzeri 
ve customerID 3. karakteri A olanları listeleme

select * from orders where orderID>=10300 AND customerId like '__a%'

--Örnek 47:
select * from customers
postalcode 6 ile başlayan 5 ile biten veya fax sütunu 0 ile 
başlayıp 4 ile biten kayıtların bu iki sütununu listeleme

select postalcode, fax from customers
where postalcode LIKE '6%0' OR fax LIKE '0%4'

--Örnek 48:
orders tablosunda shipcity sütununda LYON veya KÖLN yazanların 
shipcity, orderID, shipvia 

select shipcity='LYON' or 'KÖLN', orderId, shipvia from orders

select shipcity, orderID, shipvia
where orders from shipcity='KÖLN','LYON'

select shipcity, orderID, shipvia
from orders where shipcity='KÖLN','LYON'

select shipcity, orderId, shipvia
from orders where IN shipcity='KÖLN','LYON' 
--sınavda şıklar aynı bu şekilde gelecek

--doğrusu 
select shipcity, orderId, shipvia
from orders where shipcity='KÖLN' OR shipcity='LYON'
veya
select shipcity, orderID, shipvia from orders
where shipcity IN ('LYON','KÖLN');
--bunlar doğruları 

--Örnek 49:
order tablo. shipname f ile başla b ile bitecek
veya
freight 5-55 arasında (sınırlar dahil)

select orderID, shipname, freight from orders 
where shipname like 'f%b' or (freight>=5 and freight<=55)
veya
select orderID, shipname, freight from orders 
where shipname like 'f%b' or freight BETWEEN 5 and 55
--eğer dahil olmasaydı between li kısıma 6 ve 54 yazılması gerekli.
--2. örnekte 5 ve 6 arasında küsüratlı sayılar olduğu için çıktıda düşüş var aynı çıktı vermiyor

select freight from orders
where freight BETWEEN 5 and 6 --7 adet kayıt var o yüzden değer düşüyor çıktıda

select freight from orders
where freight BETWEEN 54 and 55 --3 kayıt var düşüş var yine

--Örnek 50:
city london fax null olmayan contact name a ile başlayan

select * from customers
where city='London' and contactname like 'a%' and fax is not null

--Örnek 51:
select customers.customerID, orders.orderID from customers,orders
--mantıklı değil 

--Örnek 52:
city madrid olan veya region null olan kayıtları listeleme customers tablosunda

select * from customers 
where city='madrid' or region is null 

--Örnek 53:
country germany, spain, uk, france veya city torino veya bergamo 
olanları city ve country sütunlarını listeleme

select country, city from customers
where country in ('Germany', 'Spain', 'UK', 'France')
or city in ('Torino','Bergamo')

--Örnek 54:
select * from customers 
where customerID like 'N_R%' 


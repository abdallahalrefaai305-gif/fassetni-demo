PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
CREATE TABLE governorates (
  id        INTEGER PRIMARY KEY,
  name_ar   TEXT    NOT NULL UNIQUE,
  name_en   TEXT    NOT NULL UNIQUE,
  is_active INTEGER NOT NULL DEFAULT 0 CHECK (is_active IN (0, 1))
);
INSERT INTO governorates VALUES(1,'القاهرة','Cairo',1);
INSERT INTO governorates VALUES(2,'الإسكندرية','Alexandria',1);
INSERT INTO governorates VALUES(3,'الجيزة','Giza',1);
INSERT INTO governorates VALUES(4,'القليوبية','Qalyubia',1);
INSERT INTO governorates VALUES(5,'الشرقية','Sharqia',1);
INSERT INTO governorates VALUES(6,'الدقهلية','Dakahlia',1);
INSERT INTO governorates VALUES(7,'الغربية','Gharbia',1);
INSERT INTO governorates VALUES(8,'المنوفية','Monufia',1);
INSERT INTO governorates VALUES(9,'البحيرة','Beheira',1);
INSERT INTO governorates VALUES(10,'كفر الشيخ','Kafr El Sheikh',1);
INSERT INTO governorates VALUES(11,'دمياط','Damietta',1);
INSERT INTO governorates VALUES(12,'بورسعيد','Port Said',1);
INSERT INTO governorates VALUES(13,'الإسماعيلية','Ismailia',1);
INSERT INTO governorates VALUES(14,'السويس','Suez',1);
INSERT INTO governorates VALUES(15,'شمال سيناء','North Sinai',1);
INSERT INTO governorates VALUES(16,'جنوب سيناء','South Sinai',1);
INSERT INTO governorates VALUES(17,'الفيوم','Fayoum',1);
INSERT INTO governorates VALUES(18,'بني سويف','Beni Suef',1);
INSERT INTO governorates VALUES(19,'المنيا','Minya',1);
INSERT INTO governorates VALUES(20,'أسيوط','Asyut',1);
INSERT INTO governorates VALUES(21,'سوهاج','Sohag',1);
INSERT INTO governorates VALUES(22,'قنا','Qena',1);
INSERT INTO governorates VALUES(23,'الأقصر','Luxor',1);
INSERT INTO governorates VALUES(24,'أسوان','Aswan',1);
INSERT INTO governorates VALUES(25,'البحر الأحمر','Red Sea',1);
INSERT INTO governorates VALUES(26,'الوادي الجديد','New Valley',1);
INSERT INTO governorates VALUES(27,'مطروح','Matrouh',1);
CREATE TABLE cities (
  id             INTEGER PRIMARY KEY,
  governorate_id INTEGER NOT NULL REFERENCES governorates (id),
  name_ar        TEXT    NOT NULL,
  name_en        TEXT    NOT NULL,
  is_active      INTEGER NOT NULL DEFAULT 1 CHECK (is_active IN (0, 1)),
  UNIQUE (governorate_id, name_ar),
  UNIQUE (governorate_id, id)
);
INSERT INTO cities VALUES(1,1,'مدينة نصر','Nasr City',1);
INSERT INTO cities VALUES(2,1,'مصر الجديدة','Heliopolis',1);
INSERT INTO cities VALUES(3,1,'المعادي','Maadi',1);
INSERT INTO cities VALUES(4,1,'القاهرة الجديدة','New Cairo',1);
INSERT INTO cities VALUES(5,1,'الشروق','El Shorouk',1);
INSERT INTO cities VALUES(6,1,'شبرا','Shubra',1);
INSERT INTO cities VALUES(7,1,'الزمالك','Zamalek',1);
INSERT INTO cities VALUES(8,1,'وسط البلد','Downtown',1);
INSERT INTO cities VALUES(9,1,'المقطم','Mokattam',1);
INSERT INTO cities VALUES(10,1,'عين شمس','Ain Shams',1);
INSERT INTO cities VALUES(11,1,'حلوان','Helwan',1);
INSERT INTO cities VALUES(12,1,'المرج','El Marg',1);
INSERT INTO cities VALUES(13,2,'سموحة','Smouha',1);
INSERT INTO cities VALUES(14,2,'سيدي بشر','Sidi Bishr',1);
INSERT INTO cities VALUES(15,2,'المنتزه','Montaza',1);
INSERT INTO cities VALUES(16,2,'العجمي','Agami',1);
INSERT INTO cities VALUES(17,2,'سبورتنج','Sporting',1);
INSERT INTO cities VALUES(18,2,'ستانلي','Stanley',1);
INSERT INTO cities VALUES(19,2,'سيدي جابر','Sidi Gaber',1);
INSERT INTO cities VALUES(20,2,'محرم بك','Moharam Bek',1);
INSERT INTO cities VALUES(21,2,'الإبراهيمية','Ibrahimia',1);
INSERT INTO cities VALUES(22,2,'العصافرة','Asafra',1);
INSERT INTO cities VALUES(23,2,'برج العرب','Borg El Arab',1);
INSERT INTO cities VALUES(24,2,'جليم','Glim',1);
INSERT INTO cities VALUES(25,3,'الجيزة','Giza',1);
INSERT INTO cities VALUES(26,3,'الهرم','Haram',1);
INSERT INTO cities VALUES(27,3,'الدقي','Dokki',1);
INSERT INTO cities VALUES(28,3,'المهندسين','Mohandessin',1);
INSERT INTO cities VALUES(29,3,'6 أكتوبر','6th of October',1);
INSERT INTO cities VALUES(30,3,'الشيخ زايد','Sheikh Zayed',1);
INSERT INTO cities VALUES(31,3,'العياط','Ayat',1);
INSERT INTO cities VALUES(32,4,'بنها','Banha',1);
INSERT INTO cities VALUES(33,4,'شبرا الخيمة','Shubra El Kheima',1);
INSERT INTO cities VALUES(34,4,'القناطر الخيرية','Qanater El Khayreya',1);
INSERT INTO cities VALUES(35,4,'قليوب','Qalyub',1);
INSERT INTO cities VALUES(36,5,'الزقازيق','Zagazig',1);
INSERT INTO cities VALUES(37,5,'العاشر من رمضان','10th of Ramadan',1);
INSERT INTO cities VALUES(38,5,'بلبيس','Bilbeis',1);
INSERT INTO cities VALUES(39,5,'منيا القمح','Minya El Qamh',1);
INSERT INTO cities VALUES(40,6,'المنصورة','Mansoura',1);
INSERT INTO cities VALUES(41,6,'طلخا','Talkha',1);
INSERT INTO cities VALUES(42,6,'ميت غمر','Mit Ghamr',1);
INSERT INTO cities VALUES(43,6,'دكرنس','Dekernes',1);
INSERT INTO cities VALUES(44,7,'طنطا','Tanta',1);
INSERT INTO cities VALUES(45,7,'المحلة الكبرى','El Mahalla El Kubra',1);
INSERT INTO cities VALUES(46,7,'كفر الزيات','Kafr El Zayat',1);
INSERT INTO cities VALUES(47,7,'زفتى','Zefta',1);
INSERT INTO cities VALUES(48,8,'شبين الكوم','Shebin El Kom',1);
INSERT INTO cities VALUES(49,8,'منوف','Menouf',1);
INSERT INTO cities VALUES(50,8,'قويسنا','Quesna',1);
INSERT INTO cities VALUES(51,8,'أشمون','Ashmoun',1);
INSERT INTO cities VALUES(52,9,'دمنهور','Damanhour',1);
INSERT INTO cities VALUES(53,9,'كفر الدوار','Kafr El Dawwar',1);
INSERT INTO cities VALUES(54,9,'رشيد','Rosetta',1);
INSERT INTO cities VALUES(55,9,'إيتاي البارود','Itay El Barud',1);
INSERT INTO cities VALUES(56,10,'كفر الشيخ','Kafr El Sheikh',1);
INSERT INTO cities VALUES(57,10,'دسوق','Desouk',1);
INSERT INTO cities VALUES(58,10,'فوه','Fuwwah',1);
INSERT INTO cities VALUES(59,10,'بيلا','Bila',1);
INSERT INTO cities VALUES(60,11,'دمياط','Damietta',1);
INSERT INTO cities VALUES(61,11,'رأس البر','Ras El Bar',1);
INSERT INTO cities VALUES(62,11,'فارسكور','Faraskour',1);
INSERT INTO cities VALUES(63,11,'كفر سعد','Kafr Saad',1);
INSERT INTO cities VALUES(64,12,'بورسعيد','Port Said',1);
INSERT INTO cities VALUES(65,12,'بورفؤاد','Port Fouad',1);
INSERT INTO cities VALUES(66,13,'الإسماعيلية','Ismailia',1);
INSERT INTO cities VALUES(67,13,'فايد','Fayed',1);
INSERT INTO cities VALUES(68,13,'أبو صوير','Abu Suweir',1);
INSERT INTO cities VALUES(69,14,'السويس','Suez',1);
INSERT INTO cities VALUES(70,14,'الأربعين','Arbaeen',1);
INSERT INTO cities VALUES(71,14,'فيصل','Faisal',1);
INSERT INTO cities VALUES(72,15,'العريش','Arish',1);
INSERT INTO cities VALUES(73,15,'بئر العبد','Bir El Abd',1);
INSERT INTO cities VALUES(74,15,'الشيخ زويد','Sheikh Zuweid',1);
INSERT INTO cities VALUES(75,16,'شرم الشيخ','Sharm El Sheikh',1);
INSERT INTO cities VALUES(76,16,'دهب','Dahab',1);
INSERT INTO cities VALUES(77,16,'نويبع','Nuweiba',1);
INSERT INTO cities VALUES(78,16,'سانت كاترين','Saint Catherine',1);
INSERT INTO cities VALUES(79,17,'الفيوم','Fayoum',1);
INSERT INTO cities VALUES(80,17,'سنورس','Sinnuris',1);
INSERT INTO cities VALUES(81,17,'إطسا','Itsa',1);
INSERT INTO cities VALUES(82,17,'طامية','Tamiya',1);
INSERT INTO cities VALUES(83,18,'بني سويف','Beni Suef',1);
INSERT INTO cities VALUES(84,18,'الواسطى','Wasta',1);
INSERT INTO cities VALUES(85,18,'ناصر','Nasser',1);
INSERT INTO cities VALUES(86,18,'إهناسيا','Ihnasia',1);
INSERT INTO cities VALUES(87,19,'المنيا','Minya',1);
INSERT INTO cities VALUES(88,19,'ملوي','Mallawi',1);
INSERT INTO cities VALUES(89,19,'بني مزار','Beni Mazar',1);
INSERT INTO cities VALUES(90,19,'سمالوط','Samalut',1);
INSERT INTO cities VALUES(91,20,'أسيوط','Asyut',1);
INSERT INTO cities VALUES(92,20,'أبنوب','Abnoub',1);
INSERT INTO cities VALUES(93,20,'ديروط','Dairut',1);
INSERT INTO cities VALUES(94,20,'منفلوط','Manfalut',1);
INSERT INTO cities VALUES(95,21,'سوهاج','Sohag',1);
INSERT INTO cities VALUES(96,21,'طهطا','Tahta',1);
INSERT INTO cities VALUES(97,21,'جرجا','Girga',1);
INSERT INTO cities VALUES(98,21,'أخميم','Akhmim',1);
INSERT INTO cities VALUES(99,22,'قنا','Qena',1);
INSERT INTO cities VALUES(100,22,'نجع حمادي','Nag Hammadi',1);
INSERT INTO cities VALUES(101,22,'قفط','Qift',1);
INSERT INTO cities VALUES(102,22,'دشنا','Deshna',1);
INSERT INTO cities VALUES(103,23,'الأقصر','Luxor',1);
INSERT INTO cities VALUES(104,23,'إسنا','Esna',1);
INSERT INTO cities VALUES(105,23,'أرمنت','Armant',1);
INSERT INTO cities VALUES(106,23,'البياضية','Bayadiya',1);
INSERT INTO cities VALUES(107,24,'أسوان','Aswan',1);
INSERT INTO cities VALUES(108,24,'كوم أمبو','Kom Ombo',1);
INSERT INTO cities VALUES(109,24,'إدفو','Edfu',1);
INSERT INTO cities VALUES(110,24,'دراو','Draw',1);
INSERT INTO cities VALUES(111,25,'الغردقة','Hurghada',1);
INSERT INTO cities VALUES(112,25,'سفاجا','Safaga',1);
INSERT INTO cities VALUES(113,25,'القصير','El Quseir',1);
INSERT INTO cities VALUES(114,25,'مرسى علم','Marsa Alam',1);
INSERT INTO cities VALUES(115,26,'الخارجة','Kharga',1);
INSERT INTO cities VALUES(116,26,'الداخلة','Dakhla',1);
INSERT INTO cities VALUES(117,26,'الفرافرة','Farafra',1);
INSERT INTO cities VALUES(118,27,'مرسى مطروح','Marsa Matrouh',1);
INSERT INTO cities VALUES(119,27,'العلمين','El Alamein',1);
INSERT INTO cities VALUES(120,27,'سيوة','Siwa',1);
INSERT INTO cities VALUES(121,27,'الضبعة','Dabaa',1);
CREATE TABLE users (
  id                     TEXT    PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  phone                  TEXT    NOT NULL UNIQUE
    CHECK (length(phone) = 13 AND phone GLOB '+201[0125][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'),
  whatsapp_number        TEXT
    CHECK (whatsapp_number IS NULL
           OR (length(whatsapp_number) = 13
               AND whatsapp_number GLOB '+201[0125][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')),
  full_name              TEXT    NOT NULL CHECK (length(full_name) BETWEEN 2 AND 80),
  avatar_url             TEXT,
  bio                    TEXT    CHECK (length(bio) <= 300),
  governorate_id         INTEGER NOT NULL,
  city_id                INTEGER NOT NULL,
  role                   TEXT    NOT NULL DEFAULT 'user'   CHECK (role IN ('user', 'admin')),
  status                 TEXT    NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'suspended', 'deleted')),
  is_phone_verified      INTEGER NOT NULL DEFAULT 0 CHECK (is_phone_verified IN (0, 1)),
  rating_as_owner_avg    NUMERIC,
  rating_as_owner_count  INTEGER NOT NULL DEFAULT 0,
  rating_as_renter_avg   NUMERIC,
  rating_as_renter_count INTEGER NOT NULL DEFAULT 0,
  last_seen_at           TEXT,
  created_at             TEXT    NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
  updated_at             TEXT    NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),   -- app sets on update
  deleted_at             TEXT,
  FOREIGN KEY (governorate_id, city_id) REFERENCES cities (governorate_id, id)
);
INSERT INTO users VALUES('32c39215e49ac73da49004c1b390961d','+201000000001','+201000000001','سارة عبد الرحمن',NULL,NULL,1,1,'user','active',1,4.9000000000000003552,7,NULL,0,NULL,'2026-12-18T19:40:46.330Z','2026-12-18T19:40:46.330Z',NULL);
INSERT INTO users VALUES('8cdf9aff48f969a3e3bccb59f8f369e4','+201000000002','+201000000002','منى شريف',NULL,NULL,1,3,'user','active',1,4.7999999999999998223,12,NULL,0,NULL,'2026-12-18T19:40:46.334Z','2026-12-18T19:40:46.334Z',NULL);
INSERT INTO users VALUES('ba171c9a02597254b6bffd3988963bad','+201000000003','+201000000003','هبة فؤاد',NULL,NULL,1,7,'user','active',1,4.9000000000000003552,9,NULL,0,NULL,'2026-12-18T19:40:46.336Z','2026-12-18T19:40:46.336Z',NULL);
INSERT INTO users VALUES('4e9b03f6d97ce8f0783809226965ac55','+201000000004','+201000000004','ياسمين كمال',NULL,NULL,2,13,'user','active',1,4.7000000000000001776,15,NULL,0,NULL,'2026-12-18T19:40:46.341Z','2026-12-18T19:40:46.341Z',NULL);
INSERT INTO users VALUES('b4b98bb9763a672bac3d779f99718524','+201000000005','+201000000005','نور الشربيني',NULL,NULL,1,2,'user','active',1,4.5999999999999996447,5,NULL,0,NULL,'2026-12-18T19:40:46.343Z','2026-12-18T19:40:46.343Z',NULL);
INSERT INTO users VALUES('648ac22276b114473dd2ebf584e7efda','+201000000006','+201000000006','دينا مصطفى',NULL,NULL,2,18,'user','active',1,4.5,6,NULL,0,NULL,'2026-12-18T19:40:46.348Z','2026-12-18T19:40:46.348Z',NULL);
CREATE TABLE otp_codes (
  id          TEXT    PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  phone       TEXT    NOT NULL,
  code_hash   TEXT    NOT NULL,
  attempts    INTEGER NOT NULL DEFAULT 0,
  expires_at  TEXT    NOT NULL,
  consumed_at TEXT,
  created_at  TEXT    NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now'))
);
CREATE TABLE devices (
  id             TEXT PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  user_id        TEXT NOT NULL REFERENCES users (id) ON DELETE CASCADE,
  platform       TEXT NOT NULL CHECK (platform IN ('ios', 'android')),
  push_token     TEXT NOT NULL UNIQUE,
  last_active_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
  created_at     TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now'))
);
CREATE TABLE occasions (
  id         INTEGER PRIMARY KEY,
  name_ar    TEXT    NOT NULL UNIQUE,
  name_en    TEXT    NOT NULL UNIQUE,
  sort_order INTEGER NOT NULL DEFAULT 0
);
INSERT INTO occasions VALUES(1,'خطوبة','Engagement',1);
INSERT INTO occasions VALUES(2,'كتب كتاب','Katb El Ketab',2);
INSERT INTO occasions VALUES(3,'فرح','Wedding',3);
INSERT INTO occasions VALUES(4,'حنة','Henna',4);
INSERT INTO occasions VALUES(5,'سبوع','Sebou',5);
INSERT INTO occasions VALUES(6,'سهرة','Evening / Soirée',6);
INSERT INTO occasions VALUES(7,'تخرج','Graduation',7);
INSERT INTO occasions VALUES(8,'عيد','Eid',8);
CREATE TABLE items (
  id              TEXT    PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  owner_id        TEXT    NOT NULL REFERENCES users (id),
  item_type       TEXT    NOT NULL CHECK (item_type IN ('dress', 'shoe', 'bag')),
  title           TEXT    NOT NULL CHECK (length(title) BETWEEN 3 AND 120),
  description     TEXT    CHECK (length(description) <= 2000),
  governorate_id  INTEGER NOT NULL,
  city_id         INTEGER NOT NULL,
  neighborhood    TEXT,
  price_per_day   NUMERIC NOT NULL CHECK (price_per_day > 0),
  deposit_amount  NUMERIC NOT NULL DEFAULT 0 CHECK (deposit_amount >= 0),
  condition       TEXT    NOT NULL CHECK (condition IN ('new', 'like_new', 'good', 'fair')),
  color           TEXT,
  brand           TEXT,
  allows_pickup   INTEGER NOT NULL DEFAULT 1 CHECK (allows_pickup IN (0, 1)),
  allows_delivery INTEGER NOT NULL DEFAULT 0 CHECK (allows_delivery IN (0, 1)),
  cleaning        TEXT    NOT NULL DEFAULT 'owner_cleans'
                  CHECK (cleaning IN ('owner_cleans', 'renter_cleans', 'fee_included')),
  cleaning_fee    NUMERIC NOT NULL DEFAULT 0 CHECK (cleaning_fee >= 0),
  min_rental_days INTEGER NOT NULL DEFAULT 1 CHECK (min_rental_days >= 1),
  max_rental_days INTEGER,
  status          TEXT    NOT NULL DEFAULT 'draft' CHECK (status IN ('draft', 'active', 'paused', 'removed')),
  views_count     INTEGER NOT NULL DEFAULT 0,
  rating_avg      NUMERIC,
  rating_count    INTEGER NOT NULL DEFAULT 0,
  published_at    TEXT,
  created_at      TEXT    NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
  updated_at      TEXT    NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
  deleted_at      TEXT,
  CHECK (allows_pickup = 1 OR allows_delivery = 1),
  CHECK (max_rental_days IS NULL OR max_rental_days >= min_rental_days),
  UNIQUE (id, item_type),
  UNIQUE (id, owner_id),
  FOREIGN KEY (governorate_id, city_id) REFERENCES cities (governorate_id, id)
);
INSERT INTO items VALUES('dcf96a1e8c4293a42d93794ef6679fa7','8cdf9aff48f969a3e3bccb59f8f369e4','dress','فستان زفاف مطرز باللؤلؤ','قطعة بحالة ممتازة، متاحة للإيجار باليوم. التواصل والاتفاق مباشرة قبل الحجز.',1,3,NULL,1200,3000,'like_new','أوف وايت','Atelier Noor',1,0,'owner_cleans',0,1,NULL,'active',74,4.4000000000000003552,7,'2026-12-18T19:40:46.350Z','2026-12-18T19:40:46.351Z','2026-12-18T19:40:46.351Z',NULL);
INSERT INTO items VALUES('0f61b952b5ebeaac0f87449085c3de95','ba171c9a02597254b6bffd3988963bad','dress','فستان سواريه أوف شولدر','قطعة بحالة ممتازة، متاحة للإيجار باليوم. التواصل والاتفاق مباشرة قبل الحجز.',1,7,NULL,650,1500,'good','نبيتي','La Reina',1,0,'owner_cleans',0,1,NULL,'active',72,4.9000000000000003552,5,'2026-12-18T19:40:46.390Z','2026-12-18T19:40:46.390Z','2026-12-18T19:40:46.390Z',NULL);
INSERT INTO items VALUES('dba0902bbc157d1e0a737e449c0efaec','32c39215e49ac73da49004c1b390961d','dress','فستان خطوبة دانتيل محتشم','قطعة بحالة ممتازة، متاحة للإيجار باليوم. التواصل والاتفاق مباشرة قبل الحجز.',1,1,NULL,500,1000,'like_new','لبني','Zara',1,0,'renter_cleans',0,1,NULL,'active',54,4.4000000000000003552,6,'2026-12-18T19:40:46.417Z','2026-12-18T19:40:46.417Z','2026-12-18T19:40:46.417Z',NULL);
INSERT INTO items VALUES('fd1a803557a329eaaf8d31d2a04306b7','b4b98bb9763a672bac3d779f99718524','dress','فستان حنة ساتان أخضر','قطعة بحالة ممتازة، متاحة للإيجار باليوم. التواصل والاتفاق مباشرة قبل الحجز.',1,2,NULL,400,800,'good','أخضر زيتي',NULL,1,0,'owner_cleans',50,1,NULL,'active',43,4.7999999999999998223,6,'2026-12-18T19:40:46.451Z','2026-12-18T19:40:46.451Z','2026-12-18T19:40:46.451Z',NULL);
INSERT INTO items VALUES('3a8513740279d024309754ea60037810','4e9b03f6d97ce8f0783809226965ac55','dress','فستان سهرة مكشكش','قطعة بحالة ممتازة، متاحة للإيجار باليوم. التواصل والاتفاق مباشرة قبل الحجز.',2,13,NULL,550,1200,'like_new','أسود','Massimo',1,0,'owner_cleans',0,1,NULL,'active',25,4.0999999999999996447,3,'2026-12-18T19:40:46.470Z','2026-12-18T19:40:46.470Z','2026-12-18T19:40:46.470Z',NULL);
INSERT INTO items VALUES('05b34e861aa64d9434e03744083287a1','648ac22276b114473dd2ebf584e7efda','dress','فستان سبوع بيبي بينك','قطعة بحالة ممتازة، متاحة للإيجار باليوم. التواصل والاتفاق مباشرة قبل الحجز.',2,18,NULL,250,500,'new','روز','Baby Chic',1,0,'owner_cleans',0,1,NULL,'active',10,4.4000000000000003552,5,'2026-12-18T19:40:46.494Z','2026-12-18T19:40:46.494Z','2026-12-18T19:40:46.494Z',NULL);
INSERT INTO items VALUES('abd9d2c38be6ac7609d940379f1ce761','8cdf9aff48f969a3e3bccb59f8f369e4','shoe','حذاء كعب ستيليتو شامواه','قطعة بحالة ممتازة، متاحة للإيجار باليوم. التواصل والاتفاق مباشرة قبل الحجز.',1,3,NULL,120,300,'good','بيج','Aldo',1,0,'renter_cleans',0,1,NULL,'active',32,4.0999999999999996447,7,'2026-12-18T19:40:46.527Z','2026-12-18T19:40:46.527Z','2026-12-18T19:40:46.527Z',NULL);
INSERT INTO items VALUES('fb75298a8d8d11dd1830b22080ef79e8','4e9b03f6d97ce8f0783809226965ac55','shoe','حذاء بلوك هيل بيج','قطعة بحالة ممتازة، متاحة للإيجار باليوم. التواصل والاتفاق مباشرة قبل الحجز.',2,13,NULL,90,200,'like_new','بيج','Charles & Keith',1,0,'owner_cleans',0,1,NULL,'active',54,4.7000000000000001776,6,'2026-12-18T19:40:46.568Z','2026-12-18T19:40:46.568Z','2026-12-18T19:40:46.568Z',NULL);
INSERT INTO items VALUES('6c4b696f7b4eb8f56481d29084614d70','ba171c9a02597254b6bffd3988963bad','shoe','صندل مسطح ذهبي','قطعة بحالة ممتازة، متاحة للإيجار باليوم. التواصل والاتفاق مباشرة قبل الحجز.',1,7,NULL,70,150,'good','ذهبي','H&M',1,0,'renter_cleans',0,1,NULL,'active',13,4.9000000000000003552,8,'2026-12-18T19:40:46.589Z','2026-12-18T19:40:46.589Z','2026-12-18T19:40:46.589Z',NULL);
INSERT INTO items VALUES('eac3909f16c364deac5427f549080afe','b4b98bb9763a672bac3d779f99718524','shoe','حذاء ماري جين لامع','قطعة بحالة ممتازة، متاحة للإيجار باليوم. التواصل والاتفاق مباشرة قبل الحجز.',1,2,NULL,80,200,'good','أسود','Dolce Vita',1,0,'owner_cleans',0,1,NULL,'active',33,4.0999999999999996447,4,'2026-12-18T19:40:46.610Z','2026-12-18T19:40:46.610Z','2026-12-18T19:40:46.610Z',NULL);
INSERT INTO items VALUES('3bc5a3a0dad4779322bd9dcfabf48ac5','ba171c9a02597254b6bffd3988963bad','bag','كلاتش سواريه بحجر','قطعة بحالة ممتازة، متاحة للإيجار باليوم. التواصل والاتفاق مباشرة قبل الحجز.',1,7,NULL,150,400,'like_new','فضي','Jimmy Choo',1,0,'owner_cleans',0,1,NULL,'active',55,4.5999999999999996447,6,'2026-12-18T19:40:46.633Z','2026-12-18T19:40:46.633Z','2026-12-18T19:40:46.633Z',NULL);
INSERT INTO items VALUES('8e85ec40afcfad764a94b7e56e420522','8cdf9aff48f969a3e3bccb59f8f369e4','bag','شنطة يد جلد طبيعي','قطعة بحالة ممتازة، متاحة للإيجار باليوم. التواصل والاتفاق مباشرة قبل الحجز.',1,3,NULL,180,500,'good','كاراميل','Furla',1,0,'owner_cleans',0,1,NULL,'active',36,4,6,'2026-12-18T19:40:46.652Z','2026-12-18T19:40:46.652Z','2026-12-19T00:11:38.233Z',NULL);
INSERT INTO items VALUES('b5520640b90a811113e23ab5e66ab40c','4e9b03f6d97ce8f0783809226965ac55','bag','شنطة سلسلة صغيرة','قطعة بحالة ممتازة، متاحة للإيجار باليوم. التواصل والاتفاق مباشرة قبل الحجز.',2,13,NULL,220,600,'like_new','أسود','Chanel',1,0,'owner_cleans',0,1,NULL,'active',56,4.2999999999999998223,7,'2026-12-18T19:40:46.668Z','2026-12-18T19:40:46.668Z','2026-12-18T19:40:46.668Z',NULL);
INSERT INTO items VALUES('f08bdf33730d7b9f6858f1a06b328969','648ac22276b114473dd2ebf584e7efda','bag','شنطة قش صيفي','قطعة بحالة ممتازة، متاحة للإيجار باليوم. التواصل والاتفاق مباشرة قبل الحجز.',2,18,NULL,100,250,'good','بيج','Mango',1,0,'renter_cleans',0,1,NULL,'active',83,4.4000000000000003552,3,'2026-12-18T19:40:46.710Z','2026-12-18T19:40:46.710Z','2026-12-18T19:40:46.710Z',NULL);
CREATE TABLE dress_details (
  item_id            TEXT    PRIMARY KEY,
  item_type          TEXT    NOT NULL DEFAULT 'dress' CHECK (item_type = 'dress'),
  size_label         TEXT,
  bust_cm            INTEGER NOT NULL CHECK (bust_cm   BETWEEN 40 AND 200),
  waist_cm           INTEGER NOT NULL CHECK (waist_cm  BETWEEN 30 AND 200),
  hips_cm            INTEGER CHECK (hips_cm BETWEEN 40 AND 220),
  length_cm          INTEGER NOT NULL CHECK (length_cm BETWEEN 40 AND 220),
  is_modest          INTEGER NOT NULL DEFAULT 0 CHECK (is_modest IN (0, 1)),
  alteration_allowed INTEGER NOT NULL DEFAULT 0 CHECK (alteration_allowed IN (0, 1)),
  alteration_notes   TEXT    CHECK (length(alteration_notes) <= 500),
  FOREIGN KEY (item_id, item_type) REFERENCES items (id, item_type) ON DELETE CASCADE
);
INSERT INTO dress_details VALUES('dcf96a1e8c4293a42d93794ef6679fa7','dress','M',88,70,96,152,0,1,NULL);
INSERT INTO dress_details VALUES('0f61b952b5ebeaac0f87449085c3de95','dress','S',84,66,92,145,0,0,NULL);
INSERT INTO dress_details VALUES('dba0902bbc157d1e0a737e449c0efaec','dress','L',92,76,102,140,1,1,NULL);
INSERT INTO dress_details VALUES('fd1a803557a329eaaf8d31d2a04306b7','dress','M',86,68,94,148,1,0,NULL);
INSERT INTO dress_details VALUES('3a8513740279d024309754ea60037810','dress','S',82,64,90,150,0,1,NULL);
INSERT INTO dress_details VALUES('05b34e861aa64d9434e03744083287a1','dress','2-3 سنين',55,50,60,60,1,0,NULL);
CREATE TABLE dress_occasions (
  item_id     TEXT    NOT NULL REFERENCES dress_details (item_id) ON DELETE CASCADE,
  occasion_id INTEGER NOT NULL REFERENCES occasions (id),
  PRIMARY KEY (item_id, occasion_id)
);
INSERT INTO dress_occasions VALUES('dcf96a1e8c4293a42d93794ef6679fa7',3);
INSERT INTO dress_occasions VALUES('dcf96a1e8c4293a42d93794ef6679fa7',2);
INSERT INTO dress_occasions VALUES('0f61b952b5ebeaac0f87449085c3de95',6);
INSERT INTO dress_occasions VALUES('0f61b952b5ebeaac0f87449085c3de95',1);
INSERT INTO dress_occasions VALUES('dba0902bbc157d1e0a737e449c0efaec',1);
INSERT INTO dress_occasions VALUES('dba0902bbc157d1e0a737e449c0efaec',4);
INSERT INTO dress_occasions VALUES('fd1a803557a329eaaf8d31d2a04306b7',4);
INSERT INTO dress_occasions VALUES('fd1a803557a329eaaf8d31d2a04306b7',5);
INSERT INTO dress_occasions VALUES('3a8513740279d024309754ea60037810',6);
INSERT INTO dress_occasions VALUES('3a8513740279d024309754ea60037810',7);
INSERT INTO dress_occasions VALUES('05b34e861aa64d9434e03744083287a1',5);
CREATE TABLE shoe_details (
  item_id        TEXT    PRIMARY KEY,
  item_type      TEXT    NOT NULL DEFAULT 'shoe' CHECK (item_type = 'shoe'),
  shoe_size      NUMERIC NOT NULL CHECK (shoe_size BETWEEN 15 AND 52),            -- EU sizing, halves allowed
  heel_type      TEXT    NOT NULL CHECK (heel_type IN ('flat', 'block', 'stiletto', 'wedge', 'platform', 'kitten')),
  heel_height_cm NUMERIC NOT NULL DEFAULT 0 CHECK (heel_height_cm BETWEEN 0 AND 20),
  sole_condition TEXT    NOT NULL CHECK (sole_condition IN ('new', 'good', 'worn', 'resoled')),
  CHECK (heel_type <> 'flat' OR heel_height_cm <= 2),
  FOREIGN KEY (item_id, item_type) REFERENCES items (id, item_type) ON DELETE CASCADE
);
INSERT INTO shoe_details VALUES('abd9d2c38be6ac7609d940379f1ce761','shoe',38,'stiletto',9,'good');
INSERT INTO shoe_details VALUES('fb75298a8d8d11dd1830b22080ef79e8','shoe',39,'block',6,'new');
INSERT INTO shoe_details VALUES('6c4b696f7b4eb8f56481d29084614d70','shoe',37,'flat',1,'good');
INSERT INTO shoe_details VALUES('eac3909f16c364deac5427f549080afe','shoe',38,'kitten',4,'worn');
CREATE TABLE bag_details (
  item_id          TEXT    PRIMARY KEY,
  item_type        TEXT    NOT NULL DEFAULT 'bag' CHECK (item_type = 'bag'),
  size             TEXT    NOT NULL CHECK (size IN ('mini', 'small', 'medium', 'large', 'extra_large')),
  width_cm         NUMERIC CHECK (width_cm  BETWEEN 3 AND 100),
  height_cm        NUMERIC CHECK (height_cm BETWEEN 3 AND 100),
  depth_cm         NUMERIC CHECK (depth_cm  BETWEEN 0 AND 60),
  material         TEXT    NOT NULL
                   CHECK (material IN ('leather', 'faux_leather', 'suede', 'fabric', 'satin', 'straw', 'metal', 'other')),
  material_notes   TEXT    CHECK (length(material_notes) <= 200),
  strap_condition  TEXT    NOT NULL DEFAULT 'good'
                   CHECK (strap_condition  IN ('not_applicable', 'new', 'good', 'worn')),
  zipper_condition TEXT    NOT NULL DEFAULT 'not_applicable'
                   CHECK (zipper_condition IN ('not_applicable', 'new', 'good', 'worn')),
  FOREIGN KEY (item_id, item_type) REFERENCES items (id, item_type) ON DELETE CASCADE
);
INSERT INTO bag_details VALUES('3bc5a3a0dad4779322bd9dcfabf48ac5','bag','mini',20,12,5,'satin',NULL,'not_applicable','good');
INSERT INTO bag_details VALUES('8e85ec40afcfad764a94b7e56e420522','bag','medium',30,22,12,'leather',NULL,'good','good');
INSERT INTO bag_details VALUES('b5520640b90a811113e23ab5e66ab40c','bag','small',24,16,7,'leather',NULL,'new','new');
INSERT INTO bag_details VALUES('f08bdf33730d7b9f6858f1a06b328969','bag','large',40,30,15,'straw',NULL,'good','not_applicable');
CREATE TABLE item_photos (
  id         TEXT    PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  item_id    TEXT    NOT NULL REFERENCES items (id) ON DELETE CASCADE,
  url        TEXT    NOT NULL,
  thumb_url  TEXT,
  position   INTEGER NOT NULL CHECK (position BETWEEN 0 AND 5),
  is_cover   INTEGER NOT NULL DEFAULT 0 CHECK (is_cover IN (0, 1)),
  created_at TEXT    NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
  UNIQUE (item_id, position)
);
INSERT INTO item_photos VALUES('b990d942cb14ee5dcfdf08de85d3c795','dcf96a1e8c4293a42d93794ef6679fa7','/uploads/dress-1.svg',NULL,0,1,'2026-12-18T19:40:46.367Z');
INSERT INTO item_photos VALUES('908b477bde9e7b1d8ab77a59e89ee698','dcf96a1e8c4293a42d93794ef6679fa7','/uploads/dress-2.svg',NULL,1,0,'2026-12-18T19:40:46.377Z');
INSERT INTO item_photos VALUES('531d2ff6d78c4dee25ccb28b4db22bb8','dcf96a1e8c4293a42d93794ef6679fa7','/uploads/dress-3.svg',NULL,2,0,'2026-12-18T19:40:46.379Z');
INSERT INTO item_photos VALUES('0715b289bccb9c22794534fef375b35d','dcf96a1e8c4293a42d93794ef6679fa7','/uploads/dress-4.svg',NULL,3,0,'2026-12-18T19:40:46.384Z');
INSERT INTO item_photos VALUES('f0f9ac7bcbbdafe7127eea91bbf1372f','0f61b952b5ebeaac0f87449085c3de95','/uploads/dress-3.svg',NULL,0,1,'2026-12-18T19:40:46.405Z');
INSERT INTO item_photos VALUES('68dab42f24af042fcc13372be8cb0c0d','0f61b952b5ebeaac0f87449085c3de95','/uploads/dress-5.svg',NULL,1,0,'2026-12-18T19:40:46.409Z');
INSERT INTO item_photos VALUES('c1a1ed3830052f7651cc855f2133217c','0f61b952b5ebeaac0f87449085c3de95','/uploads/dress-6.svg',NULL,2,0,'2026-12-18T19:40:46.413Z');
INSERT INTO item_photos VALUES('87d607c7bda8294d5a8b0c46472775c8','dba0902bbc157d1e0a737e449c0efaec','/uploads/dress-2.svg',NULL,0,1,'2026-12-18T19:40:46.437Z');
INSERT INTO item_photos VALUES('283c5890a4036a01278a4b9814150d65','dba0902bbc157d1e0a737e449c0efaec','/uploads/dress-7.svg',NULL,1,0,'2026-12-18T19:40:46.439Z');
INSERT INTO item_photos VALUES('16c4994a18f267dc3055de76f21cdbc8','dba0902bbc157d1e0a737e449c0efaec','/uploads/dress-8.svg',NULL,2,0,'2026-12-18T19:40:46.445Z');
INSERT INTO item_photos VALUES('82afca30fae531f043f443db6b697b04','fd1a803557a329eaaf8d31d2a04306b7','/uploads/dress-4.svg',NULL,0,1,'2026-12-18T19:40:46.461Z');
INSERT INTO item_photos VALUES('837af7b1357176b67d3e1aeef2b6471e','fd1a803557a329eaaf8d31d2a04306b7','/uploads/dress-5.svg',NULL,1,0,'2026-12-18T19:40:46.463Z');
INSERT INTO item_photos VALUES('3e09a96aa64a15d5bc8c5a9454d0388e','fd1a803557a329eaaf8d31d2a04306b7','/uploads/dress-6.svg',NULL,2,0,'2026-12-18T19:40:46.466Z');
INSERT INTO item_photos VALUES('05669393c6cd8cdc90ef382947a8728d','fd1a803557a329eaaf8d31d2a04306b7','/uploads/dress-1.svg',NULL,3,0,'2026-12-18T19:40:46.468Z');
INSERT INTO item_photos VALUES('21a0577b85ee4351eccac17958df3611','3a8513740279d024309754ea60037810','/uploads/dress-6.svg',NULL,0,1,'2026-12-18T19:40:46.486Z');
INSERT INTO item_photos VALUES('7fad9c42a88446e788c1d93330fab00d','3a8513740279d024309754ea60037810','/uploads/dress-7.svg',NULL,1,0,'2026-12-18T19:40:46.488Z');
INSERT INTO item_photos VALUES('1f2f019e670ec6ff49b5844a5063e41d','3a8513740279d024309754ea60037810','/uploads/dress-2.svg',NULL,2,0,'2026-12-18T19:40:46.491Z');
INSERT INTO item_photos VALUES('3e85f11ec2256e68150566267bccb648','05b34e861aa64d9434e03744083287a1','/uploads/dress-8.svg',NULL,0,1,'2026-12-18T19:40:46.511Z');
INSERT INTO item_photos VALUES('4f8ed643efd444b0132538be0815ee11','05b34e861aa64d9434e03744083287a1','/uploads/dress-3.svg',NULL,1,0,'2026-12-18T19:40:46.517Z');
INSERT INTO item_photos VALUES('94e523e912cd63be93b1a1e598d70ab8','05b34e861aa64d9434e03744083287a1','/uploads/dress-5.svg',NULL,2,0,'2026-12-18T19:40:46.520Z');
INSERT INTO item_photos VALUES('df7e17fa95791c3f40c5334b7818f8c2','abd9d2c38be6ac7609d940379f1ce761','/uploads/shoe-1.svg',NULL,0,1,'2026-12-18T19:40:46.545Z');
INSERT INTO item_photos VALUES('29cf1dccd7350c0d173afd90dd8c9742','abd9d2c38be6ac7609d940379f1ce761','/uploads/shoe-2.svg',NULL,1,0,'2026-12-18T19:40:46.551Z');
INSERT INTO item_photos VALUES('b81b5a3fa09a84d07269c973a866bc79','abd9d2c38be6ac7609d940379f1ce761','/uploads/shoe-3.svg',NULL,2,0,'2026-12-18T19:40:46.561Z');
INSERT INTO item_photos VALUES('96681a74569b05cf1d55771faf6ad066','fb75298a8d8d11dd1830b22080ef79e8','/uploads/shoe-2.svg',NULL,0,1,'2026-12-18T19:40:46.576Z');
INSERT INTO item_photos VALUES('44808e8d054514f2d023b0d2894846cb','fb75298a8d8d11dd1830b22080ef79e8','/uploads/shoe-4.svg',NULL,1,0,'2026-12-18T19:40:46.578Z');
INSERT INTO item_photos VALUES('5a0e8b66c5f5648310f4ee6912c83e66','fb75298a8d8d11dd1830b22080ef79e8','/uploads/shoe-5.svg',NULL,2,0,'2026-12-18T19:40:46.587Z');
INSERT INTO item_photos VALUES('5fb42b8d7b982aa11eba6b7e8e567e0c','6c4b696f7b4eb8f56481d29084614d70','/uploads/shoe-3.svg',NULL,0,1,'2026-12-18T19:40:46.598Z');
INSERT INTO item_photos VALUES('9c61b7fbd6ebed5608559ee9b5585ce1','6c4b696f7b4eb8f56481d29084614d70','/uploads/shoe-6.svg',NULL,1,0,'2026-12-18T19:40:46.602Z');
INSERT INTO item_photos VALUES('9d7bb76faf27b429b23d67b64afdca74','6c4b696f7b4eb8f56481d29084614d70','/uploads/shoe-7.svg',NULL,2,0,'2026-12-18T19:40:46.604Z');
INSERT INTO item_photos VALUES('fba1912bb25061d593e445144b1ece34','eac3909f16c364deac5427f549080afe','/uploads/shoe-5.svg',NULL,0,1,'2026-12-18T19:40:46.618Z');
INSERT INTO item_photos VALUES('a993459b0e4d7ec3840e68780905f496','eac3909f16c364deac5427f549080afe','/uploads/shoe-8.svg',NULL,1,0,'2026-12-18T19:40:46.621Z');
INSERT INTO item_photos VALUES('06bdebdb5afe7d433972b045f9a9fea3','eac3909f16c364deac5427f549080afe','/uploads/shoe-1.svg',NULL,2,0,'2026-12-18T19:40:46.630Z');
INSERT INTO item_photos VALUES('8a5313271186ff720de96180812741f6','3bc5a3a0dad4779322bd9dcfabf48ac5','/uploads/bag-1.svg',NULL,0,1,'2026-12-18T19:40:46.643Z');
INSERT INTO item_photos VALUES('43daca486e969ffa365b83765617b94d','3bc5a3a0dad4779322bd9dcfabf48ac5','/uploads/bag-2.svg',NULL,1,0,'2026-12-18T19:40:46.645Z');
INSERT INTO item_photos VALUES('e982c0739706c67a987feed9f5a0503e','3bc5a3a0dad4779322bd9dcfabf48ac5','/uploads/bag-3.svg',NULL,2,0,'2026-12-18T19:40:46.647Z');
INSERT INTO item_photos VALUES('7dcff964d19b8f86cfac647e0f18e845','8e85ec40afcfad764a94b7e56e420522','/uploads/bag-2.svg',NULL,0,1,'2026-12-18T19:40:46.659Z');
INSERT INTO item_photos VALUES('29a0526e96d18af3fb91874aa093d3cb','8e85ec40afcfad764a94b7e56e420522','/uploads/bag-4.svg',NULL,1,0,'2026-12-18T19:40:46.661Z');
INSERT INTO item_photos VALUES('1dd675021893d7cd5a2644cbb904c675','8e85ec40afcfad764a94b7e56e420522','/uploads/bag-5.svg',NULL,2,0,'2026-12-18T19:40:46.665Z');
INSERT INTO item_photos VALUES('e94a2d5272cdad8c44dad1303f0aa27d','b5520640b90a811113e23ab5e66ab40c','/uploads/bag-3.svg',NULL,0,1,'2026-12-18T19:40:46.679Z');
INSERT INTO item_photos VALUES('408df5055cb486544bfc346fdf0351a3','b5520640b90a811113e23ab5e66ab40c','/uploads/bag-6.svg',NULL,1,0,'2026-12-18T19:40:46.688Z');
INSERT INTO item_photos VALUES('d2cd76cbf036f1b6e6cba949c2fa9301','b5520640b90a811113e23ab5e66ab40c','/uploads/bag-7.svg',NULL,2,0,'2026-12-18T19:40:46.697Z');
INSERT INTO item_photos VALUES('541b0ec4fc003dd401cb525771c5d9e0','f08bdf33730d7b9f6858f1a06b328969','/uploads/bag-5.svg',NULL,0,1,'2026-12-18T19:40:46.737Z');
INSERT INTO item_photos VALUES('d988c45229cd7510ed274173d66322ad','f08bdf33730d7b9f6858f1a06b328969','/uploads/bag-8.svg',NULL,1,0,'2026-12-18T19:40:46.748Z');
INSERT INTO item_photos VALUES('c05fbc40ee1134c5592df913d5123522','f08bdf33730d7b9f6858f1a06b328969','/uploads/bag-1.svg',NULL,2,0,'2026-12-18T19:40:46.762Z');
CREATE TABLE bookings (
  id             TEXT    PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  item_id        TEXT    NOT NULL REFERENCES items (id),
  owner_id       TEXT    NOT NULL REFERENCES users (id),
  renter_id      TEXT    NOT NULL REFERENCES users (id),
  start_date     TEXT    NOT NULL CHECK (start_date GLOB '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]' AND date(start_date) IS NOT NULL),
  end_date       TEXT    NOT NULL CHECK (end_date   GLOB '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]' AND date(end_date)   IS NOT NULL),
  rental_days    INTEGER NOT NULL,
  handover       TEXT    NOT NULL DEFAULT 'pickup' CHECK (handover IN ('pickup', 'delivery')),
  price_per_day  NUMERIC NOT NULL,
  cleaning_fee   NUMERIC NOT NULL DEFAULT 0,
  deposit_amount NUMERIC NOT NULL DEFAULT 0,
  total_price    NUMERIC NOT NULL,
  status         TEXT    NOT NULL DEFAULT 'pending'
                 CHECK (status IN ('pending', 'accepted', 'rejected', 'cancelled_by_renter',
                                   'cancelled_by_owner', 'expired', 'completed', 'disputed')),
  renter_note    TEXT    CHECK (length(renter_note) <= 500),
  decline_reason TEXT,
  expires_at     TEXT    NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now', '+24 hours')),
  responded_at   TEXT,
  completed_at   TEXT,
  cancelled_at   TEXT,
  created_at     TEXT    NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
  updated_at     TEXT    NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')), terms_accepted_at TEXT,
  CHECK (end_date >= start_date),
  CHECK (owner_id <> renter_id),
  CHECK (rental_days = CAST(julianday(end_date) - julianday(start_date) + 1 AS INTEGER)),
  CHECK (ABS(total_price - (rental_days * price_per_day + cleaning_fee)) < 0.005),
  UNIQUE (id, owner_id, renter_id),
  FOREIGN KEY (item_id, owner_id) REFERENCES items (id, owner_id)
);
INSERT INTO bookings VALUES('c68475a2c091f7e6acc4f16000d59c54','dcf96a1e8c4293a42d93794ef6679fa7','8cdf9aff48f969a3e3bccb59f8f369e4','ba171c9a02597254b6bffd3988963bad','2026-12-28','2026-12-30',3,'pickup',1200,0,3000,3600,'accepted',NULL,NULL,'2026-12-19T19:40:46.908Z','2026-12-18T19:40:46.908Z',NULL,NULL,'2026-12-18T19:40:46.908Z','2026-12-18T19:40:46.908Z',NULL);
INSERT INTO bookings VALUES('16c8461ae2c7cf43b395a8e996a29ceb','dba0902bbc157d1e0a737e449c0efaec','32c39215e49ac73da49004c1b390961d','648ac22276b114473dd2ebf584e7efda','2026-12-25','2026-12-26',2,'pickup',500,0,1000,1000,'pending','محتاجة الفستان لخطوبتي يوم الجمعة، هجيبه وأرجعه بنفسي.',NULL,'2026-12-19T19:40:46.965Z',NULL,NULL,NULL,'2026-12-18T19:40:46.965Z','2026-12-18T19:40:46.965Z',NULL);
INSERT INTO bookings VALUES('c0336e3c33964f569f721f862d7800cb','dcf96a1e8c4293a42d93794ef6679fa7','8cdf9aff48f969a3e3bccb59f8f369e4','32c39215e49ac73da49004c1b390961d','2027-01-28','2027-01-29',2,'pickup',1200,0,3000,2400,'pending',NULL,NULL,'2026-12-20T00:03:33.725Z',NULL,NULL,NULL,'2026-12-19T00:03:33.725Z','2026-12-19T00:03:33.725Z','2026-12-19T00:03:33.725Z');
CREATE TABLE availability_blocks (
  id         TEXT PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  item_id    TEXT NOT NULL REFERENCES items (id) ON DELETE CASCADE,
  start_date TEXT NOT NULL CHECK (start_date GLOB '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]' AND date(start_date) IS NOT NULL),
  end_date   TEXT NOT NULL CHECK (end_date   GLOB '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]' AND date(end_date)   IS NOT NULL),
  reason     TEXT NOT NULL CHECK (reason IN ('booking', 'owner_blocked')),
  booking_id TEXT REFERENCES bookings (id) ON DELETE CASCADE,
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
  CHECK (end_date >= start_date),
  CHECK ((reason = 'booking') = (booking_id IS NOT NULL))
);
INSERT INTO availability_blocks VALUES('02d88dce41833f1b290683616a5626c9','dcf96a1e8c4293a42d93794ef6679fa7','2026-12-21','2026-12-24','owner_blocked',NULL,'2026-12-18T19:40:46.771Z');
INSERT INTO availability_blocks VALUES('5aa69718ede40f09bace15009c10bd77','0f61b952b5ebeaac0f87449085c3de95','2026-12-19','2026-12-20','owner_blocked',NULL,'2026-12-18T19:40:46.855Z');
INSERT INTO availability_blocks VALUES('6da6e9fd2ae83415821973f7027d6ee5','abd9d2c38be6ac7609d940379f1ce761','2026-12-23','2026-12-23','owner_blocked',NULL,'2026-12-18T19:40:46.889Z');
INSERT INTO availability_blocks VALUES('d9799c2a61a132150a7787ce503943f7','dcf96a1e8c4293a42d93794ef6679fa7','2026-12-28','2026-12-30','booking','c68475a2c091f7e6acc4f16000d59c54','2026-12-18T19:40:46.922Z');
CREATE TABLE availability_days (
  item_id  TEXT NOT NULL REFERENCES items (id) ON DELETE CASCADE,
  day      TEXT NOT NULL CHECK (day GLOB '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]' AND date(day) IS NOT NULL),
  block_id TEXT NOT NULL REFERENCES availability_blocks (id) ON DELETE CASCADE,
  PRIMARY KEY (item_id, day)
) WITHOUT ROWID;
INSERT INTO availability_days VALUES('dcf96a1e8c4293a42d93794ef6679fa7','2026-12-21','02d88dce41833f1b290683616a5626c9');
INSERT INTO availability_days VALUES('dcf96a1e8c4293a42d93794ef6679fa7','2026-12-22','02d88dce41833f1b290683616a5626c9');
INSERT INTO availability_days VALUES('dcf96a1e8c4293a42d93794ef6679fa7','2026-12-23','02d88dce41833f1b290683616a5626c9');
INSERT INTO availability_days VALUES('dcf96a1e8c4293a42d93794ef6679fa7','2026-12-24','02d88dce41833f1b290683616a5626c9');
INSERT INTO availability_days VALUES('0f61b952b5ebeaac0f87449085c3de95','2026-12-19','5aa69718ede40f09bace15009c10bd77');
INSERT INTO availability_days VALUES('0f61b952b5ebeaac0f87449085c3de95','2026-12-20','5aa69718ede40f09bace15009c10bd77');
INSERT INTO availability_days VALUES('abd9d2c38be6ac7609d940379f1ce761','2026-12-23','6da6e9fd2ae83415821973f7027d6ee5');
INSERT INTO availability_days VALUES('dcf96a1e8c4293a42d93794ef6679fa7','2026-12-28','d9799c2a61a132150a7787ce503943f7');
INSERT INTO availability_days VALUES('dcf96a1e8c4293a42d93794ef6679fa7','2026-12-29','d9799c2a61a132150a7787ce503943f7');
INSERT INTO availability_days VALUES('dcf96a1e8c4293a42d93794ef6679fa7','2026-12-30','d9799c2a61a132150a7787ce503943f7');
CREATE TABLE reviews (
  id           TEXT    PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  booking_id   TEXT    NOT NULL REFERENCES bookings (id) ON DELETE CASCADE,
  direction    TEXT    NOT NULL CHECK (direction IN ('renter_to_owner', 'owner_to_renter')),
  reviewer_id  TEXT    NOT NULL REFERENCES users (id),
  reviewee_id  TEXT    NOT NULL REFERENCES users (id),
  item_id      TEXT    NOT NULL REFERENCES items (id),
  rating       INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
  comment      TEXT    CHECK (length(comment) <= 1000),
  as_described INTEGER CHECK (as_described IN (0, 1)),
  is_hidden    INTEGER NOT NULL DEFAULT 0 CHECK (is_hidden IN (0, 1)),
  created_at   TEXT    NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
  CHECK (reviewer_id <> reviewee_id),
  UNIQUE (booking_id, direction)
);
INSERT INTO reviews VALUES('4304bbf7ad315b5b7204d175994eaddd','c68475a2c091f7e6acc4f16000d59c54','renter_to_owner','ba171c9a02597254b6bffd3988963bad','8cdf9aff48f969a3e3bccb59f8f369e4','dcf96a1e8c4293a42d93794ef6679fa7',5,'الفستان زي الصور بالظبط، ومنى متعاونة جدًا والمواعيد مضبوطة.',NULL,0,'2026-12-18T19:40:46.979Z');
INSERT INTO reviews VALUES('e4b36740867c1c1ac7c3bb52790ae28a','c68475a2c091f7e6acc4f16000d59c54','owner_to_renter','8cdf9aff48f969a3e3bccb59f8f369e4','ba171c9a02597254b6bffd3988963bad','dcf96a1e8c4293a42d93794ef6679fa7',5,'المستأجرة محترمة ورجّعت الفستان نضيف في الميعاد.',NULL,0,'2026-12-18T19:40:46.988Z');
CREATE TABLE favorites (
  user_id    TEXT NOT NULL REFERENCES users (id) ON DELETE CASCADE,
  item_id    TEXT NOT NULL REFERENCES items (id) ON DELETE CASCADE,
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
  PRIMARY KEY (user_id, item_id)
);
INSERT INTO favorites VALUES('32c39215e49ac73da49004c1b390961d','6c4b696f7b4eb8f56481d29084614d70','2026-12-18T20:41:22.035Z');
CREATE TABLE reports (
  id               TEXT PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  reporter_id      TEXT NOT NULL REFERENCES users (id),
  target_item_id   TEXT REFERENCES items (id)   ON DELETE CASCADE,
  target_user_id   TEXT REFERENCES users (id)   ON DELETE CASCADE,
  target_review_id TEXT REFERENCES reviews (id) ON DELETE CASCADE,
  reason           TEXT NOT NULL CHECK (reason IN ('fake_listing', 'inappropriate_photos', 'scam',
                                                   'damaged_item', 'no_show', 'other')),
  details          TEXT CHECK (length(details) <= 1000),
  status           TEXT NOT NULL DEFAULT 'open' CHECK (status IN ('open', 'reviewing', 'resolved', 'dismissed')),
  handled_by       TEXT REFERENCES users (id),
  resolution_note  TEXT,
  created_at       TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
  resolved_at      TEXT,
  CHECK ((target_item_id IS NOT NULL) + (target_user_id IS NOT NULL) + (target_review_id IS NOT NULL) = 1)
);
CREATE TABLE notifications (
  id         TEXT    PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  user_id    TEXT    NOT NULL REFERENCES users (id) ON DELETE CASCADE,
  type       TEXT    NOT NULL CHECK (type IN ('booking_request', 'booking_accepted', 'booking_rejected',
                                              'booking_cancelled', 'booking_expired', 'booking_reminder',
                                              'review_received', 'review_reminder', 'report_update', 'system')),
  title      TEXT    NOT NULL,
  body       TEXT,
  data       TEXT    NOT NULL DEFAULT '{}' CHECK (json_valid(data)),
  is_read    INTEGER NOT NULL DEFAULT 0 CHECK (is_read IN (0, 1)),
  created_at TEXT    NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now'))
);
INSERT INTO notifications VALUES('a5aa23ce2818f0e2aa28adc5cff847cb','32c39215e49ac73da49004c1b390961d','booking_request','طلب حجز جديد','دينا مصطفى طلبت فستان خطوبة دانتيل محتشم ليومين.','{}',0,'2026-12-18T19:40:46.998Z');
INSERT INTO notifications VALUES('84eb87296581369f3475832d3a0b4a4c','8cdf9aff48f969a3e3bccb59f8f369e4','booking_request','طلب حجز جديد','سارة عبد الرحمن طلبت «فستان زفاف مطرز باللؤلؤ» من 2027-01-28 لـ 2027-01-29.','{"booking_id":"c0336e3c33964f569f721f862d7800cb"}',0,'2026-12-19T00:03:33.730Z');
CREATE TABLE contact_events (
  id         TEXT PRIMARY KEY DEFAULT (lower(hex(randomblob(16)))),
  item_id    TEXT NOT NULL REFERENCES items (id) ON DELETE CASCADE,
  user_id    TEXT REFERENCES users (id) ON DELETE SET NULL,
  channel    TEXT NOT NULL CHECK (channel IN ('whatsapp', 'call')),
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now'))
);
CREATE UNIQUE INDEX uq_item_one_cover ON item_photos (item_id) WHERE is_cover = 1;
CREATE UNIQUE INDEX uq_block_per_booking ON availability_blocks (booking_id) WHERE booking_id IS NOT NULL;
CREATE INDEX idx_days_block ON availability_days (block_id);
CREATE INDEX idx_users_location   ON users (governorate_id, city_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_otp_phone        ON otp_codes (phone, created_at DESC);
CREATE INDEX idx_devices_user     ON devices (user_id);
CREATE INDEX idx_items_browse ON items (governorate_id, city_id, item_type, price_per_day)
  WHERE status = 'active' AND deleted_at IS NULL;
CREATE INDEX idx_items_owner  ON items (owner_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_items_recent ON items (published_at DESC) WHERE status = 'active' AND deleted_at IS NULL;
CREATE INDEX idx_dress_size     ON dress_details (bust_cm, waist_cm, length_cm);
CREATE INDEX idx_dress_modest   ON dress_details (is_modest) WHERE is_modest = 1;
CREATE INDEX idx_dress_occasion ON dress_occasions (occasion_id);
CREATE INDEX idx_shoe_filter    ON shoe_details (shoe_size, heel_type);
CREATE INDEX idx_bag_filter     ON bag_details (size, material);
CREATE INDEX idx_blocks_item_dates ON availability_blocks (item_id, start_date, end_date);
CREATE INDEX idx_bookings_renter  ON bookings (renter_id, status, created_at DESC);
CREATE INDEX idx_bookings_owner   ON bookings (owner_id, status, created_at DESC);
CREATE INDEX idx_bookings_item    ON bookings (item_id, start_date, end_date);
CREATE INDEX idx_bookings_expiry  ON bookings (expires_at) WHERE status = 'pending';
CREATE INDEX idx_reviews_reviewee ON reviews (reviewee_id, direction, created_at DESC);
CREATE INDEX idx_reviews_item     ON reviews (item_id, created_at DESC);
CREATE INDEX idx_favorites_item   ON favorites (item_id);
CREATE INDEX idx_reports_status   ON reports (status, created_at);
CREATE INDEX idx_notif_user       ON notifications (user_id, is_read, created_at DESC);
CREATE INDEX idx_contact_item     ON contact_events (item_id, created_at DESC);
COMMIT;
CREATE TABLE IF NOT EXISTS sessions (
  sid        TEXT PRIMARY KEY,
  user_id    TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now'))
);

BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "Categories" (
	"category_id"	INTEGER,
	"category_name"	TEXT NOT NULL UNIQUE,
	PRIMARY KEY("category_id")
);
CREATE TABLE IF NOT EXISTS "Customers" (
	"customer_id"	INTEGER,
	"last_name"	TEXT NOT NULL,
	"first_name"	TEXT NOT NULL,
	"middle_name"	TEXT,
	PRIMARY KEY("customer_id")
);
CREATE TABLE IF NOT EXISTS "Manufacturers" (
	"manufacturer_id"	INTEGER,
	"manufacturer_name"	TEXT NOT NULL UNIQUE,
	PRIMARY KEY("manufacturer_id")
);
CREATE TABLE IF NOT EXISTS "Materials" (
	"material_id"	INTEGER,
	"material_name"	TEXT NOT NULL UNIQUE,
	PRIMARY KEY("material_id")
);
CREATE TABLE IF NOT EXISTS "Order_Items" (
	"order_item_id"	INTEGER,
	"order_id"	INTEGER NOT NULL,
	"product_variant_id"	INTEGER NOT NULL,
	"quantity"	INTEGER NOT NULL CHECK("quantity" > 0),
	"unit_price"	NUMERIC NOT NULL CHECK("unit_price" >= 0),
	PRIMARY KEY("order_item_id"),
	FOREIGN KEY("order_id") REFERENCES "Orders"("order_id") ON DELETE CASCADE,
	FOREIGN KEY("product_variant_id") REFERENCES "Product_Variants"("product_variant_id")
);
CREATE TABLE IF NOT EXISTS "Orders" (
	"order_id"	INTEGER,
	"order_number"	INTEGER NOT NULL UNIQUE,
	"order_date"	TEXT NOT NULL,
	"customer_id"	INTEGER NOT NULL,
	PRIMARY KEY("order_id"),
	FOREIGN KEY("customer_id") REFERENCES "Customers"("customer_id")
);
CREATE TABLE IF NOT EXISTS "Product_Variants" (
	"product_variant_id"	INTEGER,
	"product_id"	INTEGER NOT NULL,
	"variant_id"	INTEGER NOT NULL,
	"available_quantity"	INTEGER NOT NULL CHECK("available_quantity" >= 0),
	UNIQUE("product_id","variant_id"),
	PRIMARY KEY("product_variant_id"),
	FOREIGN KEY("product_id") REFERENCES "Products"("product_id"),
	FOREIGN KEY("variant_id") REFERENCES "Variants"("variant_id")
);
CREATE TABLE IF NOT EXISTS "Products" (
	"product_id"	INTEGER,
	"sku"	TEXT NOT NULL UNIQUE,
	"product_name"	TEXT NOT NULL,
	"description"	TEXT,
	"base_price"	NUMERIC NOT NULL CHECK("base_price" >= 0),
	"image_file"	TEXT,
	"subcategory_id"	INTEGER NOT NULL,
	"manufacturer_id"	INTEGER NOT NULL,
	"material_id"	INTEGER NOT NULL,
	PRIMARY KEY("product_id"),
	FOREIGN KEY("manufacturer_id") REFERENCES "Manufacturers"("manufacturer_id"),
	FOREIGN KEY("material_id") REFERENCES "Materials"("material_id"),
	FOREIGN KEY("subcategory_id") REFERENCES "Subcategories"("subcategory_id")
);
CREATE TABLE IF NOT EXISTS "Roles" (
	"role_id"	INTEGER,
	"role_name"	TEXT NOT NULL UNIQUE,
	PRIMARY KEY("role_id")
);
CREATE TABLE IF NOT EXISTS "Subcategories" (
	"subcategory_id"	INTEGER,
	"subcategory_name"	TEXT NOT NULL,
	"category_id"	INTEGER NOT NULL,
	UNIQUE("category_id","subcategory_name"),
	PRIMARY KEY("subcategory_id"),
	FOREIGN KEY("category_id") REFERENCES "Categories"("category_id")
);
CREATE TABLE IF NOT EXISTS "Users" (
	"user_id"	INTEGER,
	"last_name"	TEXT NOT NULL,
	"first_name"	TEXT NOT NULL,
	"middle_name"	TEXT,
	"login"	TEXT NOT NULL UNIQUE,
	"role_id"	INTEGER NOT NULL,
	PRIMARY KEY("user_id"),
	FOREIGN KEY("role_id") REFERENCES "Roles"("role_id")
);
CREATE TABLE IF NOT EXISTS "Variants" (
	"variant_id"	INTEGER,
	"variant_name"	TEXT NOT NULL UNIQUE,
	PRIMARY KEY("variant_id")
);
INSERT INTO "Categories" VALUES (1,'Рюкзаки');
INSERT INTO "Categories" VALUES (2,'Спальное снаряжение');
INSERT INTO "Categories" VALUES (3,'Укрытия');
INSERT INTO "Customers" VALUES (1,'Борисова','Нина','Сергеевна');
INSERT INTO "Customers" VALUES (2,'Власов','Иван','Денисович');
INSERT INTO "Customers" VALUES (3,'Горина','Ирина','Владимировна');
INSERT INTO "Customers" VALUES (4,'Давыдов','Артур','Витальевич');
INSERT INTO "Customers" VALUES (5,'Дроздова','Лидия','Викторовна');
INSERT INTO "Customers" VALUES (6,'Зимин','Олег','Романович');
INSERT INTO "Customers" VALUES (7,'Корнева','Инга','Олеговна');
INSERT INTO "Customers" VALUES (8,'Сафонов','Павел','Григорьевич');
INSERT INTO "Customers" VALUES (9,'Тихонова','Анна','Дмитриевна');
INSERT INTO "Manufacturers" VALUES (1,'Белый склон');
INSERT INTO "Manufacturers" VALUES (2,'Вольный ветер');
INSERT INTO "Manufacturers" VALUES (3,'Земляника');
INSERT INTO "Manufacturers" VALUES (4,'Лесная артель');
INSERT INTO "Manufacturers" VALUES (5,'Речной берег');
INSERT INTO "Manufacturers" VALUES (6,'Северная нить');
INSERT INTO "Manufacturers" VALUES (7,'Скальный двор');
INSERT INTO "Manufacturers" VALUES (8,'Тихий лагерь');
INSERT INTO "Materials" VALUES (1,'Вспененный полиэтилен');
INSERT INTO "Materials" VALUES (2,'Двухслойный вспененный полиэтилен');
INSERT INTO "Materials" VALUES (3,'Нейлон 210D рипстоп, эластичный шнур');
INSERT INTO "Materials" VALUES (4,'Нейлон 30D, микроволокно');
INSERT INTO "Materials" VALUES (5,'Нейлон 30D, термополиуретан');
INSERT INTO "Materials" VALUES (6,'Нейлон 330D, полиэстер');
INSERT INTO "Materials" VALUES (7,'Нейлон 40D, полиэфирное волокно');
INSERT INTO "Materials" VALUES (8,'Нейлон 40D, термополиуретан');
INSERT INTO "Materials" VALUES (9,'Нейлон 420D, сетка');
INSERT INTO "Materials" VALUES (10,'Нейлон 500D, вспененный полиэтилен');
INSERT INTO "Materials" VALUES (11,'Нейлон 70D с пропиткой, алюминий');
INSERT INTO "Materials" VALUES (12,'Нейлон 70D, стропа');
INSERT INTO "Materials" VALUES (13,'Нейлон рипстоп 420D');
INSERT INTO "Materials" VALUES (14,'Полиэстер 190T, полая синтетическая нить');
INSERT INTO "Materials" VALUES (15,'Полиэстер 190T, стальной каркас');
INSERT INTO "Materials" VALUES (16,'Полиэстер 210T с пропиткой');
INSERT INTO "Materials" VALUES (17,'Полиэстер 210T, холлофайбер');
INSERT INTO "Materials" VALUES (18,'Полиэстер 300D, стальные стойки');
INSERT INTO "Materials" VALUES (19,'Полиэстер 420D, сетчатая подкладка');
INSERT INTO "Materials" VALUES (20,'Полиэстер 450D, сетка');
INSERT INTO "Materials" VALUES (21,'Полиэстер 600D, алюминиевые латы');
INSERT INTO "Materials" VALUES (22,'Полиэстер 68D, дуги из алюминия');
INSERT INTO "Materials" VALUES (23,'Полиэстер 75D, алюминий');
INSERT INTO "Materials" VALUES (24,'Полиэстер 75D, дуги из дюралюминия');
INSERT INTO "Materials" VALUES (25,'Полиэстер 75D, открытоячеистая пена');
INSERT INTO "Materials" VALUES (26,'Полиэстер рипстоп, полиуретановое покрытие');
INSERT INTO "Materials" VALUES (27,'Полиэстер рипстоп, синтетический пух');
INSERT INTO "Materials" VALUES (28,'Полиэстер с полиуретановой пропиткой');
INSERT INTO "Materials" VALUES (29,'Силиконизированный нейлон 40D');
INSERT INTO "Materials" VALUES (30,'Силиконизированный нейлон, алюминий');
INSERT INTO "Products" VALUES (1,'TR-001','Рюкзак «Мох»','Компактный рюкзак с округлой молнией и мягкими лямками для коротких выходов.',3490,'TR-001.png',1,4,19);
INSERT INTO "Products" VALUES (2,'TR-002','Рюкзак «Быстрина»','Передняя эластичная шнуровка удерживает ветровку на переходе.',4280,'TR-002.png',1,5,3);
INSERT INTO "Products" VALUES (3,'TR-003','Рюкзак «Листопад»','Боковые карманы для фляг и передний карман с изогнутой молнией.',3860,'TR-003.png',1,3,20);
INSERT INTO "Products" VALUES (4,'TR-004','Рюкзак «Черника»','Вход в основное отделение сворачивается и фиксируется ремнём.',5120,'TR-004.png',1,4,28);
INSERT INTO "Products" VALUES (5,'TR-005','Рюкзак «Зарница»','Основное отделение открывается по периметру для удобной укладки вещей.',4750,'TR-005.png',1,5,6);
INSERT INTO "Products" VALUES (6,'TR-006','Рюкзак «Перевал»','Верхний клапан и фронтальный сетчатый карман для вещей в дороге.',8880,'TR-006.png',2,7,9);
INSERT INTO "Products" VALUES (7,'TR-007','Рюкзак «Горизонт»','Два объёмных боковых кармана и регулируемая спинка.',12490,'TR-007.png',2,1,21);
INSERT INTO "Products" VALUES (8,'TR-008','Рюкзак «Лесник»','Сворачиваемая горловина защищает содержимое от брызг.',10980,'TR-008.png',2,4,13);
INSERT INTO "Products" VALUES (9,'TR-009','Рюкзак «Рассвет»','Клапан регулируется по высоте, на поясном ремне предусмотрены карманы.',13760,'TR-009.png',2,3,10);
INSERT INTO "Products" VALUES (10,'TR-010','Рюкзак «Камень»','Боковые стяжки фиксируют груз, широкий пояс распределяет нагрузку.',14850,'TR-010.png',2,7,21);
INSERT INTO "Products" VALUES (11,'TR-011','Палатка «Роща»','Самонесущая полусфера с перекрёстными дугами и тамбуром.',11200,'TR-011.png',5,1,22);
INSERT INTO "Products" VALUES (12,'TR-012','Палатка «Песчаник»','Туннельная конструкция на трёх дугах с торцевым входом.',15840,'TR-012.png',5,2,24);
INSERT INTO "Products" VALUES (13,'TR-013','Палатка «Седловина»','Низкий купол с перекрёстными дугами и тамбуром для снаряжения.',22490,'TR-013.png',5,7,30);
INSERT INTO "Products" VALUES (14,'TR-014','Палатка «Уголёк»','Двухслойная полусфера с боковым тамбуром.',13560,'TR-014.png',5,6,23);
INSERT INTO "Products" VALUES (15,'TR-015','Палатка «Слобода»','Высокая кемпинговая палатка с почти вертикальными стенками.',26900,'TR-015.png',5,8,15);
INSERT INTO "Products" VALUES (16,'TR-016','Палатка «Ельник»','Туннельная палатка с удлинённым передним тамбуром для рюкзаков.',18700,'TR-016.png',5,1,11);
INSERT INTO "Products" VALUES (17,'TR-017','Тент «Жнивьё»','Прямоугольное полотнище для двускатной установки между опорами.',4200,'TR-017.png',6,2,26);
INSERT INTO "Products" VALUES (18,'TR-018','Тент «Поляна»','Шестиугольный тент с усиленными точками крепления растяжек.',5680,'TR-018.png',6,8,12);
INSERT INTO "Products" VALUES (19,'TR-019','Тент «Терракота»','Квадратный тент с центральной петлёй можно установить домиком.',6480,'TR-019.png',6,3,16);
INSERT INTO "Products" VALUES (20,'TR-020','Тент «Стриж»','Ромбовидное укрытие с двумя основными точками подвеса.',5170,'TR-020.png',6,5,29);
INSERT INTO "Products" VALUES (21,'TR-021','Тент «Дюна»','Широкий групповой навес на четырёх опорах.',9820,'TR-021.png',6,8,18);
INSERT INTO "Products" VALUES (22,'TR-022','Спальник «Озеро»','Кокон с капюшоном и поперечными секциями утеплителя.',7680,'TR-022.png',4,6,7);
INSERT INTO "Products" VALUES (23,'TR-023','Спальник «Костёр»','Тёплый кокон с диагональной стёжкой и планкой вдоль молнии.',8950,'TR-023.png',4,1,27);
INSERT INTO "Products" VALUES (24,'TR-024','Спальник «Опушка»','Прямоугольный мешок расстёгивается в одеяло.',5930,'TR-024.png',4,4,14);
INSERT INTO "Products" VALUES (25,'TR-025','Спальник «Сумерки»','Зауженный кокон с регулируемым капюшоном и мягкой подкладкой.',9280,'TR-025.png',4,6,4);
INSERT INTO "Products" VALUES (26,'TR-026','Спальник «Морошка»','Мешок-одеяло с боковой молнией и карманом для мелочей.',6240,'TR-026.png',4,3,17);
INSERT INTO "Products" VALUES (27,'TR-027','Коврик «Лишайник»','Ячеистый складной коврик собирается гармошкой.',1890,'TR-027.png',3,4,1);
INSERT INTO "Products" VALUES (28,'TR-028','Коврик «Волна»','Надувной прямоугольный коврик с поперечными камерами и клапаном.',4970,'TR-028.png',3,5,8);
INSERT INTO "Products" VALUES (29,'TR-029','Коврик «Глина»','Самонадувающийся коврик с округлыми углами и поворотным клапаном.',5460,'TR-029.png',3,8,25);
INSERT INTO "Products" VALUES (30,'TR-030','Коврик «Олива»','Гладкий пенополиэтиленовый коврик сворачивается в рулон.',1320,'TR-030.png',3,2,2);
INSERT INTO "Products" VALUES (31,'TR-031','Коврик «Слива»','Зауженный надувной коврик с продольными камерами.',6480,NULL,3,6,5);
INSERT INTO "Roles" VALUES (1,'Авторизованный пользователь');
INSERT INTO "Roles" VALUES (2,'Администратор');
INSERT INTO "Roles" VALUES (3,'Менеджер');
INSERT INTO "Subcategories" VALUES (1,'Однодневные рюкзаки',1);
INSERT INTO "Subcategories" VALUES (2,'Треккинговые рюкзаки',1);
INSERT INTO "Subcategories" VALUES (3,'Коврики',2);
INSERT INTO "Subcategories" VALUES (4,'Спальные мешки',2);
INSERT INTO "Subcategories" VALUES (5,'Палатки',3);
INSERT INTO "Subcategories" VALUES (6,'Тенты',3);
INSERT INTO "Users" VALUES (1,'Белов','Максим','Андреевич','m.belov',2);
INSERT INTO "Users" VALUES (2,'Смирнова','Алёна','Игоревна','a.smirnova',2);
INSERT INTO "Users" VALUES (3,'Ушаков','Роман','Олегович','r.ushakov',2);
INSERT INTO "Users" VALUES (4,'Громова','Тамара','Ильинична','t.gromova',2);
INSERT INTO "Users" VALUES (5,'Носова','Ольга','Павловна','o.nosova',3);
INSERT INTO "Users" VALUES (6,'Ефимов','Глеб','Петрович','g.efimov',3);
INSERT INTO "Users" VALUES (7,'Кирсанов','Вадим','Ильич','v.kirsanov',3);
INSERT INTO "Users" VALUES (8,'Миронова','Вера','Юрьевна','v.mironova',3);
INSERT INTO "Users" VALUES (9,'Мазур','Лев','Антонович','l.mazur',3);
INSERT INTO "Users" VALUES (10,'Синицына','Марина','Даниловна','m.sinitsyna',3);
INSERT INTO "Users" VALUES (11,'Чернов','Андрей','Борисович','a.chernov',3);
INSERT INTO "Users" VALUES (12,'Дроздова','Лидия','Викторовна','l.drozdova',1);
INSERT INTO "Users" VALUES (13,'Сафонов','Павел','Григорьевич','p.safonov',1);
INSERT INTO "Users" VALUES (14,'Тихонова','Анна','Дмитриевна','a.tikhonova',1);
INSERT INTO "Users" VALUES (15,'Зимин','Олег','Романович','o.zimin',1);
INSERT INTO "Users" VALUES (16,'Корнева','Инга','Олеговна','i.korneva',1);
INSERT INTO "Users" VALUES (17,'Власов','Иван','Денисович','i.vlasov',1);
INSERT INTO "Users" VALUES (18,'Горина','Ирина','Владимировна','i.gorina',1);
INSERT INTO "Users" VALUES (19,'Давыдов','Артур','Витальевич','a.davydov',1);
INSERT INTO "Users" VALUES (20,'Борисова','Нина','Сергеевна','n.borisova',1);
CREATE INDEX IF NOT EXISTS "idx_order_items_order" ON "Order_Items" (
	"order_id"
);
CREATE INDEX IF NOT EXISTS "idx_order_items_variant" ON "Order_Items" (
	"product_variant_id"
);
CREATE INDEX IF NOT EXISTS "idx_orders_customer" ON "Orders" (
	"customer_id"
);
CREATE INDEX IF NOT EXISTS "idx_product_variants_product" ON "Product_Variants" (
	"product_id"
);
CREATE INDEX IF NOT EXISTS "idx_product_variants_variant" ON "Product_Variants" (
	"variant_id"
);
CREATE INDEX IF NOT EXISTS "idx_products_manufacturer" ON "Products" (
	"manufacturer_id"
);
CREATE INDEX IF NOT EXISTS "idx_products_material" ON "Products" (
	"material_id"
);
CREATE INDEX IF NOT EXISTS "idx_products_subcategory" ON "Products" (
	"subcategory_id"
);
CREATE INDEX IF NOT EXISTS "idx_subcategories_category" ON "Subcategories" (
	"category_id"
);
CREATE INDEX IF NOT EXISTS "idx_users_role" ON "Users" (
	"role_id"
);
COMMIT;

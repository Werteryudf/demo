from django.db import models


class Categories(models.Model):
    category_id = models.AutoField(primary_key=True)
    category_name = models.TextField(unique=True)

    class Meta:
        managed = False
        db_table = 'Categories'


class Customers(models.Model):
    customer_id = models.AutoField(primary_key=True)
    last_name = models.TextField()
    first_name = models.TextField()
    middle_name = models.TextField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'Customers'


class Manufacturers(models.Model):
    manufacturer_id = models.AutoField(primary_key=True)
    manufacturer_name = models.TextField(unique=True)

    class Meta:
        managed = False
        db_table = 'Manufacturers'


class Materials(models.Model):
    material_id = models.AutoField(primary_key=True)
    material_name = models.TextField(unique=True)

    class Meta:
        managed = False
        db_table = 'Materials'


class OrderItems(models.Model):
    order_item_id = models.AutoField(primary_key=True)
    order = models.ForeignKey('Orders', models.CASCADE)
    product_variant = models.ForeignKey('ProductVariants', models.DO_NOTHING)
    quantity = models.IntegerField()
    unit_price = models.TextField()

    class Meta:
        managed = False
        db_table = 'Order_Items'


class Orders(models.Model):
    order_id = models.AutoField(primary_key=True)
    order_number = models.IntegerField(unique=True)
    order_date = models.TextField()
    customer = models.ForeignKey(Customers, models.DO_NOTHING)

    class Meta:
        managed = False
        db_table = 'Orders'


class ProductVariants(models.Model):
    product_variant_id = models.AutoField(primary_key=True)
    product = models.ForeignKey('Products', models.DO_NOTHING)
    variant = models.ForeignKey('Variants', models.DO_NOTHING)
    available_quantity = models.IntegerField()

    class Meta:
        managed = False
        db_table = 'Product_Variants'


class Products(models.Model):
    product_id = models.AutoField(primary_key=True)
    sku = models.TextField(unique=True)
    product_name = models.TextField()
    description = models.TextField(blank=True, null=True)
    base_price = models.TextField()
    image_file = models.TextField(blank=True, null=True)
    subcategory = models.ForeignKey('Subcategories', models.DO_NOTHING)
    manufacturer = models.ForeignKey(Manufacturers, models.DO_NOTHING)
    material = models.ForeignKey(Materials, models.DO_NOTHING)

    class Meta:
        managed = False
        db_table = 'Products'


class Roles(models.Model):
    role_id = models.AutoField(primary_key=True)
    role_name = models.TextField(unique=True)

    class Meta:
        managed = False
        db_table = 'Roles'


class Subcategories(models.Model):
    subcategory_id = models.AutoField(primary_key=True)
    subcategory_name = models.TextField()
    category = models.ForeignKey(Categories, models.DO_NOTHING)

    class Meta:
        managed = False
        db_table = 'Subcategories'


class Users(models.Model):
    user_id = models.AutoField(primary_key=True)
    last_name = models.TextField()
    first_name = models.TextField()
    middle_name = models.TextField(blank=True, null=True)
    login = models.TextField(unique=True)
    role = models.ForeignKey(Roles, models.DO_NOTHING)

    class Meta:
        managed = False
        db_table = 'Users'


class Variants(models.Model):
    variant_id = models.AutoField(primary_key=True)
    variant_name = models.TextField(unique=True)

    class Meta:
        managed = False
        db_table = 'Variants'

from datetime import date
from decimal import Decimal, ROUND_HALF_UP
from pathlib import Path

from django.contrib.staticfiles import finders
from django.db.models import Sum
from django.shortcuts import render

from .models import OrderItems, Products


def catalog(request):
    training_date = date(2027, 6, 1)
    previous_month = date(2027, 5, 1)
    ordered_ids = set(OrderItems.objects.filter(
        order__order_date__gte=previous_month.isoformat(),
        order__order_date__lt=training_date.isoformat(),
    ).values_list('product_variant__product_id', flat=True))
    products = Products.objects.select_related(
        'manufacturer', 'subcategory__category', 'material',
    ).annotate(stock=Sum('productvariants__available_quantity', default=0)).order_by('pk')
    for product in products:
        price = Decimal(str(product.base_price))
        if product.pk not in ordered_ids:
            price *= Decimal('0.75')
        product.price = price.quantize(Decimal('0.01'), rounding=ROUND_HALF_UP)
        image = f'products/{Path(product.image_file).name}' if product.image_file else ''
        product.image = image if image and finders.find(image) else 'picture.png'
    return render(request, 'catalog.html', {'products': products})

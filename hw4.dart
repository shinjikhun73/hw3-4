enum DeliveryType { pickUp, delivery }

class Product {
  final String name;
  final double price;

  Product({required this.name, required this.price});
}

class Order {
  List<Product> products = [];
  final DeliveryType deliveryType;
  String? address;

  Order({required this.products, required this.deliveryType, this.address});

  double totalAmount() {
    double total = 0;
    for (var product in products) {
      total += product.price;
    }
    return total;
  }

  void printDetails() {
    print('====== Order Details ======');
    print('Products:');

    for (var product in products) {
      print('+${product.name}, price: \$${product.price.toString()}');
    }

    print('\nTotal Amount: \$${totalAmount.toString()}');

    String deliveryText = deliveryType == DeliveryType.pickUp ? 'Pick Up': 'Delivery';
    print('Delivery Type: $deliveryText');

    if (deliveryType == DeliveryType.delivery && address != null) {
      print('Address: ${address}');
    }
    print('===========================\n');
  }
}

main() {
  Product gpu = Product(name: "RTX 5070", price: 500.0);
  Product monitor = Product(name: "MSI Monitor", price: 199.90);
  Product case1 = Product(name: "DREAMER Case", price: 120.50);
  Product case2 = Product(name: "Ancient Case", price: 99.99);

  Order order1 = Order(
    products: [gpu, monitor, case1],
    deliveryType: DeliveryType.pickUp,
  );
  Order order2 = Order(
    products: [case2, monitor],
    deliveryType: DeliveryType.delivery,
    address: ' Street 138, Toul Kork, Phnom Penh ',
  );

  order1.printDetails();
  order2.printDetails();
}

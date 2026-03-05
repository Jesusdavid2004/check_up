class Order {
  final int? id;
  final String productName;
  final double totalPrice;
  final String paymentMethod;
  final String? cardHolder;
  final String? cardLastFour;
  final String? promoCode;
  final String createdAt;

  Order({
    this.id,
    required this.productName,
    required this.totalPrice,
    required this.paymentMethod,
    this.cardHolder,
    this.cardLastFour,
    this.promoCode,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'product_name': productName,
        'total_price': totalPrice,
        'payment_method': paymentMethod,
        'card_holder': cardHolder,
        'card_last_four': cardLastFour,
        'promo_code': promoCode,
        'created_at': createdAt,
      };

  factory Order.fromMap(Map<String, dynamic> map) => Order(
        id: map['id'],
        productName: map['product_name'],
        totalPrice: map['total_price'],
        paymentMethod: map['payment_method'],
        cardHolder: map['card_holder'],
        cardLastFour: map['card_last_four'],
        promoCode: map['promo_code'],
        createdAt: map['created_at'],
      );
}

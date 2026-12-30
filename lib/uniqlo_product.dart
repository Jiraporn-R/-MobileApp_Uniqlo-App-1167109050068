class UniqloProduct {
  final String title;
  final String imageUrl;
  final String price;
  final String? discountPrice;
  final String? promotion;

  const UniqloProduct({
    required this.title,
    required this.imageUrl,
    required this.price,
    this.discountPrice,
    this.promotion,
  });

  static final List<UniqloProduct> samples = List.generate(
    20,
    (index) {
      final n = index + 1;
      final hasPromo = n % 2 == 0;
      return UniqloProduct(
        title: 'Uniqlo Item $n',
        imageUrl: 'assets/images/item_${n.toString().padLeft(2, '0')}.png',
        price: '฿990',
        discountPrice: hasPromo ? '฿790' : null,
        promotion: hasPromo ? 'Limited Offer' : null,
      );
    },
  );
}
class BikeItem {
  final int id;
  final String type;
  final String name;
  final String price;
  final String imageAsset;
  final bool hasDiscount;

  BikeItem({
    required this.id,
    required this.type,
    required this.name,
    required this.price,
    required this.imageAsset,
    this.hasDiscount = false,
  });
}
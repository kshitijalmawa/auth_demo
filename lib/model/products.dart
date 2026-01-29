class ProductModel {
  final int id;
  final String name;
  final double price;
  final String? description;
  final String? ownerEmail;
  final String? imageUrl;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    this.description,
    this.ownerEmail,
    this.imageUrl,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      price: json['price'].toDouble(),
      description: json['description'],
      ownerEmail: json['owner_email'],
      imageUrl: json['image_url'],
    );
  }
}

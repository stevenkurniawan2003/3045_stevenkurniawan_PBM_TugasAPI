class ProductModel {
  final int id;
  final String name;
  final int price;
  final String description;
  final String? githubUrl;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    this.githubUrl,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is double) return value.toInt();
      if (value is String) {
        final text = value.trim();
        final parsedInt = int.tryParse(text);
        if (parsedInt != null) return parsedInt;

        final parsedDouble = double.tryParse(text.replaceAll(',', '.'));
        if (parsedDouble != null) return parsedDouble.toInt();

        final cleaned = text.replaceAll(RegExp(r'[^0-9.-]'), '');
        final parsedIntClean = int.tryParse(cleaned);
        if (parsedIntClean != null) return parsedIntClean;
        final parsedDoubleClean = double.tryParse(cleaned);
        if (parsedDoubleClean != null) return parsedDoubleClean.toInt();
      }
      return 0;
    }

    return ProductModel(
      id: parseInt(json['id'] ?? json['product_id']),
      name: json['name']?.toString() ?? '',
      price: parseInt(json['price'] ?? json['harga']),
      description:
          json['description']?.toString() ?? json['desc']?.toString() ?? '',
      githubUrl: json['github_url']?.toString(),
    );
  }
}

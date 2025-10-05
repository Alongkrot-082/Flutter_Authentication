// To parse this JSON data, do
//
//     final productDb = productDbFromJson(jsonString);

import 'dart:convert';

ProductDb productDbFromJson(String str) => ProductDb.fromJson(json.decode(str));

String productDbToJson(ProductDb data) => json.encode(data.toJson());

class ProductDb {
  int id;
  String productName;
  String productType;
  int price;
  int unit;

  ProductDb({
    required this.id,
    required this.productName,
    required this.productType,
    required this.price,
    required this.unit,
  });

  factory ProductDb.fromJson(Map<String, dynamic> json) => ProductDb(
    id: json["id"],
    productName: json["product_name"],
    productType: json["product_type"],
    price: json["price"],
    unit: json["unit"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "product_name": productName,
    "product_type": productType,
    "price": price,
    "unit": unit,
  };
}

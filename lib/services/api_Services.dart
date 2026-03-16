import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';


class ApiService {
  Future<ProductModel> fetchProducts() async {
    final response = await http.get(
      Uri.parse("https://www.wantapi.com/products.php"),
      );
    if (response.statusCode == 200) {
      final Data = jsonDecode(response.body);

      return ProductModel.fromJson(Data);
    } else {
      throw Exception('Failed to load products');
    }
  }
}
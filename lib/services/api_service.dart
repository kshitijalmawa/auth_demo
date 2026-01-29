import 'dart:convert';
import 'dart:async';
import 'package:auth_demo/core/session.dart';
import 'package:auth_demo/model/products.dart';
import 'package:http/http.dart' as http;

class ApiService {
  ApiService._();

  static final ApiService _instance = ApiService._();
  static ApiService get instance => _instance;

  static const String baseUrl = 'http://192.168.1.44:8000';

  Future<bool> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      Session.instance.authToken = body['access_token'];
      return true;
    }
    return false;
  }

  Future<List<ProductModel>> fetchProducts() async {
    final response = await http.get(
      Uri.parse('$baseUrl/products'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${Session.instance.authToken}',
      },
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      return [];
    }
  }

  Future<bool> createProduct({
    required String name,
    required String? description,
    required double price,
    required String? imageUrl,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/products/'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${Session.instance.authToken}',
      },
      body: jsonEncode({
        'name': name,
        'description': description,
        'price': price,
        'image_url': imageUrl,
      }),
    );

    return response.statusCode == 200;
  }
}

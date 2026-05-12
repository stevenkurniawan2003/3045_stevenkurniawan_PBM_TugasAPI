import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/produk_model.dart';

class ApiService {
  static const String baseUrl = "https://task.itprojects.web.id/api";

  // ================= LOGIN =================

  static Future<Map<String, dynamic>> login(
    String username,
    String password,
  ) async {
    final url = Uri.parse('$baseUrl/auth/login');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'username': username,
        'password': password,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return {
        'success': true,
        'data': data,
      };
    } else {
      return {
        'success': false,
        'message': data['message'],
      };
    }
  }

  // ================= GET PRODUCTS =================

  static Future<List<ProductModel>> getProducts(
      String token,
      ) async {

    final url = Uri.parse('$baseUrl/products');

    final response = await http.get(

      url,

      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },

    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {

      final payload = data is Map<String, dynamic> ? data['data'] ?? data : data;
      final rawProducts = _extractProductList(payload);

      if (rawProducts == null) {
        throw Exception('Format respon produk tidak sesuai.');
      }

      return rawProducts
          .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
          .toList();

    } else {

      throw Exception('Gagal mengambil produk');

    }
  }

  static List<dynamic>? _extractProductList(dynamic rawData) {
    if (rawData is List) return rawData;
    if (rawData is Map<String, dynamic>) {
      if (rawData['data'] is List) return rawData['data'] as List<dynamic>;
      if (rawData['products'] is List) return rawData['products'] as List<dynamic>;
      if (rawData['items'] is List) return rawData['items'] as List<dynamic>;
      for (final value in rawData.values) {
        if (value is List) return value;
      }
    }
    return null;
  }

  // ================= ADD PRODUCT =================

  static Future<bool> addProduct(
      String token,
      String name,
      int price,
      String description,
      ) async {

    final url = Uri.parse('$baseUrl/products');

    final response = await http.post(

      url,

      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },

      body: jsonEncode({
        'name': name,
        'price': price,
        'harga': price,
        'description': description,
      }),

    );

    if (response.statusCode == 200 ||
        response.statusCode == 201) {

      return true;

    } else {

      return false;

    }
  }

  // ================= SUBMIT PRODUCT =================

  static Future<bool> submitProduct(
    String token,
    String name,
    int price,
    String description,
    String githubUrl,
  ) async {
    final url = Uri.parse('$baseUrl/products/submit');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'name': name,
        'price': price,
        'harga': price,
        'description': description,
        'github_url': githubUrl,
      }),
    );

    if (response.statusCode == 200 ||
        response.statusCode == 201) {
      return true;
    } else {
      return false;
    }
  }
}

import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

class ApiService {
  // Public API lấy danh sách 30 Pokémon
  static const String apiUrl = 'https://pokeapi.co/api/v2/pokemon?limit=30';

  Future<List<Pokemon>> fetchPokemons({bool simulateError = false}) async {
    try {
      // Giả lập delay 1.5 giây để giảng viên thấy rõ vòng xoay Loading
      await Future.delayed(const Duration(milliseconds: 1500));

      // Giả lập lỗi mạng để test Error UI và Retry
      if (simulateError) {
        throw Exception('Mất kết nối mạng. Vui lòng kiểm tra lại!');
      }

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> results = data['results'];

        return results.map((json) => Pokemon.fromJson(json)).toList();
      } else {
        throw Exception('Lỗi server: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Mất kết nối mạng. Vui lòng kiểm tra lại!');
    } catch (e) {
      // Bắt lỗi parse dữ liệu hoặc lỗi khác
      throw Exception('Lỗi: $e');
    }
  }
}

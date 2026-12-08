import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/app_models.dart';

class StorageService {
  static const String _ordersKey = 'metro_student_orders_v1';
  static const String _nameKey = 'metro_student_name';
  static const String _phoneKey = 'metro_student_phone';
  static const String _gradeKey = 'metro_student_grade';

  Future<Map<String, String>> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'name': prefs.getString(_nameKey) ?? '',
      'phone': prefs.getString(_phoneKey) ?? '',
      'grade': prefs.getString(_gradeKey) ?? 'الصف الثالث الثانوي',
    };
  }

  Future<void> saveProfile({
    required String name,
    required String phone,
    required String grade,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, name);
    await prefs.setString(_phoneKey, phone);
    await prefs.setString(_gradeKey, grade);
  }

  Future<List<StudentOrder>> loadOrders() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_ordersKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((item) => StudentOrder.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveOrders(List<StudentOrder> orders) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(orders.map((o) => o.toJson()).toList());
    await prefs.setString(_ordersKey, encoded);
  }
}

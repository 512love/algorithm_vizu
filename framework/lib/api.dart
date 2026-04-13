import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';

final nQueenProvider = FutureProvider.autoDispose.family<List<List<int>>, int>((ref, n) async {
  
  final url = Uri.parse('http://localhost:8000/n_queen/$n/');
  
  final response = await http.get(url);
  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);
    return data.map((solution) => List<int>.from(solution)).toList();
  } else {
    throw Exception('Failed to load N-Queen solutions');
  }
});

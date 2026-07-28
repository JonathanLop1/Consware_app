import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/solicitud.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:5000/api';

  static Future<List<Solicitud>> obtenerSolicitudes(String empleadoId) async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/solicitudes?empleadoId=$empleadoId'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> body = jsonDecode(response.body);
        return body.map((item) => Solicitud.fromJson(item)).toList();
      } else {
        throw Exception('Error al cargar las solicitudes (${response.statusCode})');
      }
    } catch (e) {
      throw Exception('No se pudo conectar con el servidor. Verifica tu conexión.');
    }
  }

  static Future<bool> crearSolicitud({
    required String empleadoId,
    required double monto,
    required String categoria,
    required String descripcion,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/solicitudes'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'empleadoId': empleadoId,
          'monto': monto,
          'categoria': categoria,
          'descripcion': descripcion,
        }),
      );

      if (response.statusCode == 201) {
        return true;
      } else {
        final error = jsonDecode(response.body);
        throw Exception(error['message'] ?? 'Error al registrar la solicitud');
      }
    } catch (e) {
      throw Exception('Error de red: $e');
    }
  }
}
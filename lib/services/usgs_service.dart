import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/earthquake_model.dart';

class UsgsService {
  // Traemos todos los de las últimas 24 horas
  static const String _baseUrl = 
      'https://earthquake.usgs.gov/earthquakes/feed/v1.0/summary/all_day.geojson';

  Future<List<Earthquake>> fetchEarthquakes() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List features = data['features'];

        return features
            .map((json) => Earthquake.fromJson(json))
            // Filtramos estrictamente los mayores a 4 grados
            .where((sismo) => sismo.magnitude > 4.0)
            .toList();
      } else {
        throw Exception('Error al cargar datos del API USGS -no jalo-');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}
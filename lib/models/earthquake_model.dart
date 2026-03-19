class Earthquake {
  final String id;
  final String title;
  final String place;
  final double magnitude;
  final double latitude;
  final double longitude;

  Earthquake({
    required this.id,
    required this.title,
    required this.place,
    required this.magnitude,
    required this.latitude,
    required this.longitude,
  });

  factory Earthquake.fromJson(Map<String, dynamic> json) {
    final properties = json['properties'];
    final geometry = json['geometry'];
    final coordinates = geometry['coordinates']; // [longitud, latitud, profundidad]

    return Earthquake(
      id: json['id'],
      title: properties['title'] ?? 'Sismo',
      place: properties['place'] ?? 'Ubicación desconocida',
      // Convertimos a double por si el API manda un entero (ej. 4 en vez de 4.0)
      magnitude: (properties['mag'] ?? 0.0).toDouble(),
      longitude: (coordinates[0]).toDouble(),
      latitude: (coordinates[1]).toDouble(),
    );
  }
}
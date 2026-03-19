import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../services/usgs_service.dart';
import '../models/earthquake_model.dart';

class PantallaMapa extends StatefulWidget {
  @override
  _PantallaMapaState createState() => _PantallaMapaState();
}

class _PantallaMapaState extends State<PantallaMapa> {
  Set<Marker> _marcadores = {};
  bool _estaCargando = true;
  final UsgsService _usgsService = UsgsService();

  @override
  void initState() {
    super.initState();
    _cargarDatosSismicos();
  }

  void _cargarDatosSismicos() async {
    try {
      final sismos = await _usgsService.fetchEarthquakes();
      
      setState(() {
        _marcadores = sismos.map((s) {
          // Lógica de 3 colores según la intensidad
          double colorMarcador;
          if (s.magnitude >= 6.0) {
            colorMarcador = BitmapDescriptor.hueRed; // Sismos fuertes (Rojo)
          } else if (s.magnitude >= 5.0) {
            colorMarcador = BitmapDescriptor.hueOrange; // Sismos moderados (Naranja)
          } else {
            colorMarcador = BitmapDescriptor.hueYellow; // Sismos de 4.0 a 4.9 (Amarillo)
          }

          return Marker(
            markerId: MarkerId(s.id),
            position: LatLng(s.latitude, s.longitude),
            infoWindow: InfoWindow(
              title: "Mag: ${s.magnitude.toStringAsFixed(1)}",
              snippet: s.place,
            ),
            icon: BitmapDescriptor.defaultMarkerWithHue(colorMarcador),
          );
        }).toSet();
        _estaCargando = false;
      });
    } catch (e) {
      print("Error: $e");
      setState(() => _estaCargando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sismos > 4.0 (Tiempo Real)"),
        backgroundColor: Colors.redAccent,
      ),
      body: _estaCargando 
        ? const Center(child: CircularProgressIndicator())
        : GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: LatLng(17.0260, -96.7240), // Cámara inicial enfocada en el sur
              zoom: 5.5,
            ),
            markers: _marcadores,
          ),
    );
  }
}
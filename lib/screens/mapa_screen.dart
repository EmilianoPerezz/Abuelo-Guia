import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/requisitos.dart';
import '../services/tramite.dart';
import '../services/voz_service.dart';
import '../theme/app_colors.dart';
import '../widgets/big_button.dart';
import '../widgets/info_card.dart';
import '../widgets/secondary_button.dart';

class MapaScreen extends StatefulWidget {
  const MapaScreen({super.key});

  @override
  State<MapaScreen> createState() => _MapaScreenState();
}

class _MapaScreenState extends State<MapaScreen> {
  final MapController _mapa = MapController();
  Modulo _elegido = tramite.actual.modulos.first;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _leer());
  }

  @override
  void dispose() {
    VozService.callar();
    super.dispose();
  }

  void _leer() {
    VozService.hablar(
        '${_elegido.nombre}. ${_elegido.direccion}. ${_elegido.aviso} Para ir, toque Cómo llegar.');
  }

  void _elegir(Modulo m) {
    setState(() => _elegido = m);
    _mapa.move(LatLng(m.latitud, m.longitud), 15);
    _leer();
  }

  Future<void> _abrir(Uri enlace) async {
    VozService.callar();
    var abierto = false;
    try {
      abierto = await launchUrl(enlace, mode: LaunchMode.externalApplication);
    } catch (e) {
      abierto = false;
    }
    if (!abierto && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('No pude abrir el mapa.', style: TextStyle(fontSize: 20)),
      ));
    }
  }

  void _comoLlegar() {
    _abrir(Uri.https('www.google.com', '/maps/dir/', {
      'api': '1',
      'destination': _elegido.direccion,
    }));
  }

  @override
  Widget build(BuildContext context) {
    final modulos = tramite.actual.modulos;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SecondaryButton(
                texto: 'Volver a mis documentos',
                icono: Icons.arrow_back,
                onPressed: () => Navigator.pop(context),
              ),
              const SizedBox(height: 24),
              Text('¿Dónde lo hago?',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 16),
              Container(
                height: 320,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.borde, width: 3),
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias,
                child: FlutterMap(
                  mapController: _mapa,
                  options: MapOptions(
                    initialCenter: LatLng(_elegido.latitud, _elegido.longitud),
                    initialZoom: 14,
                    interactionOptions: const InteractionOptions(
                      flags: InteractiveFlag.pinchZoom | InteractiveFlag.drag,
                    ),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.example.abuelo_guia',
                    ),
                    MarkerLayer(
                      markers: [
                        for (final m in modulos)
                          Marker(
                            point: LatLng(m.latitud, m.longitud),
                            width: 60,
                            height: 60,
                            alignment: Alignment.topCenter,
                            child: GestureDetector(
                              onTap: () => _elegir(m),
                              child: Icon(
                                Icons.location_on,
                                size: 60,
                                color: m == _elegido ? AppColors.error : AppColors.borde,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SimpleAttributionWidget(source: Text('OpenStreetMap')),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              for (final m in modulos) ...[
                GestureDetector(
                  onTap: () => _elegir(m),
                  child: InfoCard(
                    titulo: m.nombre,
                    texto: '${m.direccion}\n${m.aviso}',
                    icono: Icons.location_on,
                    borde: m == _elegido ? AppColors.error : AppColors.borde,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 12),
              BigButton(
                texto: 'Cómo llegar',
                icono: Icons.directions,
                onPressed: _comoLlegar,
              ),
              const SizedBox(height: 16),
              SecondaryButton(
                texto: 'Ver más módulos',
                icono: Icons.open_in_new,
                onPressed: () => _abrir(Uri.https('ubicatumodulo.bienestar.gob.mx')),
              ),
              const SizedBox(height: 16),
              SecondaryButton(
                texto: 'Escuchar la dirección',
                icono: Icons.volume_up,
                onPressed: _leer,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

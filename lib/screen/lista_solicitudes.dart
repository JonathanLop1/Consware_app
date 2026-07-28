import 'package:flutter/material.dart';
import '../models/solicitud.dart';
import '../services/api_service.dart';
import 'crear_solicitudes.dart';

class ListaSolicitudesScreen extends StatefulWidget {
  final String empleadoId;
  const ListaSolicitudesScreen({super.key, required this.empleadoId});

  @override
  State<ListaSolicitudesScreen> createState() => _ListaSolicitudesScreenState();
}

class _ListaSolicitudesScreenState extends State<ListaSolicitudesScreen> {
  late Future<List<Solicitud>> _futureSolicitudes;

  @override
  void initState() {
    super.initState();
    _cargarData();
  }

  void _cargarData() {
    setState(() {
      _futureSolicitudes = ApiService.obtenerSolicitudes(widget.empleadoId);
    });
  }

  Color _obtenerColorEstado(int estado) {
    switch (estado) {
      case 1:
        return Colors.orange; // Pendiente
      case 2:
        return Colors.green; // Aprobada
      case 3:
        return Colors.red; // Rechazada
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mis Solicitudes (${widget.empleadoId})'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _cargarData,
          ),
        ],
      ),
      body: FutureBuilder<List<Solicitud>>(
        future: _futureSolicitudes,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red, size: 60),
                    const SizedBox(height: 12),
                    Text(
                      'Ocurrió un problema:\n${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _cargarData,
                      child: const Text('Reintentar'),
                    ),
                  ],
                ),
              ),
            );
          }

          final solicitudes = snapshot.data ?? [];

          if (solicitudes.isEmpty) {
            return const Center(child: Text('No tienes solicitudes registradas.'));
          }

          return ListView.builder(
            itemCount: solicitudes.length,
            itemBuilder: (context, index) {
              final item = solicitudes[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text('\$${item.monto.toStringAsFixed(0)} COP - ${item.categoria}'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.descripcion),
                      if (item.estado == 3 && item.motivoRechazo != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Motivo rechazo: ${item.motivoRechazo}',
                          style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ],
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _obtenerColorEstado(item.estado),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      item.estadoTexto,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final res = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CrearSolicitudScreen(empleadoId: widget.empleadoId),
            ),
          );
          if (res == true) _cargarData();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
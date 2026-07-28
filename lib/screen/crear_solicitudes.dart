import 'package:flutter/material.dart';
import '../services/api_service.dart';

class CrearSolicitudScreen extends StatefulWidget {
  final String empleadoId;
  const CrearSolicitudScreen({super.key, required this.empleadoId});

  @override
  State<CrearSolicitudScreen> createState() => _CrearSolicitudScreenState();
}

class _CrearSolicitudScreenState extends State<CrearSolicitudScreen> {
  final _formKey = GlobalKey<FormState>();
  final _montoController = TextEditingController();
  final _categoriaController = TextEditingController();
  final _descripcionController = TextEditingController();
  bool _cargando = false;

  void _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _cargando = true);

    try {
      final monto = double.parse(_montoController.text);
      await ApiService.crearSolicitud(
        empleadoId: widget.empleadoId,
        monto: monto,
        categoria: _categoriaController.text,
        descripcion: _descripcionController.text,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Solicitud creada exitosamente')),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registrar Gasto')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _montoController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Monto (COP)'),
                validator: (val) {
                  if (val == null || val.isEmpty) return 'Ingrese un monto';
                  final num = double.tryParse(val);
                  if (num == null || num <= 0) return 'Ingrese un monto válido y mayor a 0';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _categoriaController,
                decoration: const InputDecoration(labelText: 'Categoría (ej. Transporte, Almuerzo)'),
                validator: (val) => (val == null || val.isEmpty) ? 'Ingrese una categoría' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descripcionController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Descripción'),
                validator: (val) => (val == null || val.isEmpty) ? 'Ingrese una descripción' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _cargando ? null : _guardar,
                child: _cargando
                    ? const CircularProgressIndicator()
                    : const Text('Enviar Solicitud'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
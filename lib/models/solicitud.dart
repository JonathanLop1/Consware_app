class Solicitud {
  final int id;
  final String empleadoId;
  final double monto;
  final String categoria;
  final String descripcion;
  final int estado; // 1: Pendiente, 2: Aprobada, 3: Rechazada
  final String? motivoRechazo;
  final DateTime fechaCreacion;

  Solicitud({
    required this.id,
    required this.empleadoId,
    required this.monto,
    required this.categoria,
    required this.descripcion,
    required this.estado,
    this.motivoRechazo,
    required this.fechaCreacion,
  });

  factory Solicitud.fromJson(Map<String, dynamic> json) {
    return Solicitud(
      id: json['id'],
      empleadoId: json['empleadoId'] ?? '',
      monto: (json['monto'] as num).toDouble(),
      categoria: json['categoria'] ?? '',
      descripcion: json['descripcion'] ?? '',
      estado: json['estado'],
      motivoRechazo: json['motivoRechazo'],
      fechaCreacion: DateTime.parse(json['fechaCreacion']),
    );
  }

  String get estadoTexto {
    switch (estado) {
      case 1:
        return 'Pendiente';
      case 2:
        return 'Aprobada';
      case 3:
        return 'Rechazada';
      default:
        return 'Desconocido';
    }
  }
}
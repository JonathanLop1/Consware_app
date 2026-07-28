# Sistema de Reembolso de Gastos - App Móvil (Consware)

Aplicación móvil desarrollada en Flutter para que los empleados puedan registrar solicitudes de reembolso de gastos corporativos y consultar el estado de sus trámites en tiempo real.

---

## 🏗️ Estado del Proyecto

- [x] **Parte 1:** API REST en ASP.NET Core y Base de Datos SQL (Completado).
- [x] **Parte 2:** App Móvil para Empleados en Flutter (Completado y Validado).
- [ ] **Parte 3:** Panel Web para Aprobadores en Angular (En desarrollo).

---

## 🚀 Parte 2 · App Móvil en Flutter

### 1. Requisitos e Instalación Local
* **Flutter SDK:** ^3.0.0
* **Dart SDK:** Incluido con Flutter.
* **API ASP.NET Core:** Debe estar ejecutándose (`http://localhost:5000` o IP local).

#### Pasos para ejecutar:
```bash
# 1. Instalar dependencias
flutter pub get

# 2. Ejecutar en Chrome / Web (Puerto 8081)
flutter run -d chrome --web-port=8081

# 3. Ejecutar en Emulador Android (Asegurar que ApiService use [http://10.0.2.2:5000/api](http://10.0.2.2:5000/api))
flutter run

```

---

### 2. Decisiones Técnicas

* **Arquitectura Limpia:** Separación estricta de responsabilidades en carpetas (`models/`, `services/`, `screens/`).
* **Manejo de Estado Simplificado:** Uso de `StatefulWidget` con `FutureBuilder` para la carga asíncrona de datos desde la API.
* **Resiliencia y Manejo de Errores de Red:** Captura explícita de excepciones con tiempos de espera (`timeout`), mensajes amigables al usuario y botón de reintento directo en la interfaz sin romper la app.
* **Validaciones en Pantalla:** Formulario con validación de tipos de datos, montos numéricos mayores a cero y campos requeridos antes de emitir la petición HTTP.
* **Experiencia de Usuario (UX):** Uso de badges de color para indicar visualmente el estado (`Verde`: Aprobada, `Naranja`: Pendiente, `Rojo`: Rechazada) y muestra clara del motivo de rechazo devuelto por el servidor.

---

### 3. Reporte de Pruebas Realizadas

Se ejecutó y validó la aplicación tanto en emulador como en **Chrome (`http://localhost:8081`)**:

1. **Flujo de Creación de Solicitud:**
* Registro exitoso de gastos con montos $\le \$500.000$ COP (Aprobación automática devuelta por la API).
* Registro exitoso de gastos con montos $> \$500.000$ COP (Estado inicial `Pendiente`).


2. **Validación de Formularios:**
* Bloqueo de peticiones al enviar montos vacíos, iguales o inferiores a cero.


3. **Mapeo y UI Dinámica:**
* Visualización correcta de estados mediante badges.
* Renderizado del mensaje de rechazo cuando una solicitud cambia a estado `Rechazada`.



---

## 🤖 Uso de IA

* **Herramientas utilizadas:** ChatGPT / Gemini como asistente de desarrollo y estructuración UI.
* **Uso específico:**
* Estructuración rápida de modelos de serialización JSON (`Solicitud.fromJson`).
* Creación del layout base para los widgets de Flutter (`ListView.builder`, `TextFormField` con validadores).
* La lógica de integración con el servicio de red (`ApiService`), manejo de excepciones HTTP y ajustes de comunicación CORS/puertos locales fueron revisados y validados manualmente.
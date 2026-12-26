import 'package:material_ui/material_ui.dart';

import '../models/fecha.dart';

class ResultadoScreen extends StatefulWidget {
  final Fecha fecha;

  const ResultadoScreen({super.key, required this.fecha});

  @override
  State<ResultadoScreen> createState() => _ResultadoScreenState();
}

class _ResultadoScreenState extends State<ResultadoScreen> {
  int indice = 0;

  // Tarjeta reutilizable
  Widget tarjeta(String titulo, String resultado, IconData icono) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(icono, size: 35, color: Colors.indigo),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    resultado,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Pestaña 1: Edad
  Widget pantallaEdad() {
    List<int> edad = widget.fecha.calcularEdad();

    int dias = widget.fecha.diasParaCumpleanios();

    String cumpleanios = widget.fecha.formatearFecha(
      widget.fecha.proximoCumpleanios(),
    );

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        tarjeta(
          'Edad exacta',
          '${edad[0]} años, ${edad[1]} meses '
              'y ${edad[2]} días',
          Icons.cake,
        ),

        tarjeta(
          'Días para el próximo cumpleaños',
          dias == 0 ? '¡Feliz cumpleaños!' : '$dias días',
          Icons.hourglass_bottom,
        ),

        tarjeta('Próximo cumpleaños', cumpleanios, Icons.event),
      ],
    );
  }

  // Pestaña 2: Calendario
  Widget pantallaCalendario() {
    bool coincide = widget.fecha.comprobarZeller();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        tarjeta(
          'Fecha de nacimiento',
          widget.fecha.formatearFecha(widget.fecha.obtenerFecha()),
          Icons.calendar_today,
        ),

        tarjeta(
          'Congruencia de Zeller',
          widget.fecha.diaSegunZeller(),
          Icons.calculate,
        ),

        tarjeta(
          'Valor de h',
          widget.fecha.calcularZeller().toString(),
          Icons.numbers,
        ),

        tarjeta(
          'DateTime.weekday',
          widget.fecha.diaSegunDateTime(),
          Icons.calendar_month,
        ),

        Card(
          color: coincide ? Colors.green.shade50 : Colors.red.shade50,
          child: ListTile(
            leading: Icon(
              coincide ? Icons.check_circle : Icons.error,
              color: coincide ? Colors.green : Colors.red,
            ),
            title: Text(
              coincide
                  ? 'Los resultados coinciden'
                  : 'Los resultados no coinciden',
            ),
          ),
        ),
      ],
    );
  }

  // Pestaña 3: Curiosidades
  Widget pantallaCuriosidades() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        tarjeta('Signo zodiacal', widget.fecha.signoZodiacal(), Icons.star),

        tarjeta(
          'Estación del año',
          widget.fecha.estacionDelAnio(),
          Icons.wb_sunny,
        ),

        tarjeta(
          'Años bisiestos vividos',
          widget.fecha.contarBisiestos().toString(),
          Icons.event_repeat,
        ),

        tarjeta(
          '¿Nació en un año bisiesto?',
          Fecha.esBisiesto(widget.fecha.anio) ? 'Sí' : 'No',
          Icons.calendar_month,
        ),

        const Text(
          'Las estaciones corresponden al hemisferio norte.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pantallas = [
      pantallaEdad(),
      pantallaCalendario(),
      pantallaCuriosidades(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultados'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: pantallas[indice],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indice,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,

        onTap: (valor) {
          setState(() {
            indice = valor;
          });
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.cake), label: 'Edad'),

          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Calendario',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome),
            label: 'Curiosidades',
          ),
        ],
      ),
    );
  }
}

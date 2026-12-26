import 'package:material_ui/material_ui.dart';

import '../models/fecha.dart';
import 'resultadoScreen.dart';

class InicioScreen extends StatefulWidget {
  const InicioScreen({super.key});

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  final formulario = GlobalKey<FormState>();

  final fechaController = TextEditingController();

  void calcular() {
    if (formulario.currentState!.validate()) {
      List<String> partes = fechaController.text.split('/');

      Fecha fecha = Fecha(
        int.parse(partes[0]),
        int.parse(partes[1]),
        int.parse(partes[2]),
      );

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ResultadoScreen(fecha: fecha)),
      );
    }
  }

  @override
  void dispose() {
    fechaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de fechas'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Form(
          key: formulario,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 30),

              const Icon(Icons.calendar_month, size: 90, color: Colors.indigo),

              const SizedBox(height: 20),

              const Text(
                'Fecha de nacimiento',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text(
                'Descubre información sobre tu nacimiento.',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              TextFormField(
                controller: fechaController,
                keyboardType: TextInputType.datetime,
                maxLength: 10,
                decoration: const InputDecoration(
                  labelText: 'Fecha de nacimiento',
                  hintText: 'dd/mm/aaaa',
                  prefixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(),
                ),
                validator: (valor) {
                  return Fecha.validarFecha(valor ?? '');
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: calcular,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
                child: const Text('Calcular'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  // _formKey es la llave del formulario, nos sirve para validar todos los campos
  final _formKey = GlobalKey<FormState>();

  // Un controller por cada campo, así podemos leer lo que escribió el usuario
  final nombreController = TextEditingController();
  final edadController = TextEditingController();
  final correoController = TextEditingController();
  // Los dos campos nuevos que se agregaron
  final telefonoController = TextEditingController();
  final ciudadController = TextEditingController();

  @override
  void dispose() {
    // Limpiamos los controllers cuando ya no se usan para no desperdiciar memoria
    nombreController.dispose();
    edadController.dispose();
    correoController.dispose();
    telefonoController.dispose();
    ciudadController.dispose();
    super.dispose();
  }

  // Función para checar que la edad sea un número positivo
  bool _esNumeroPositivo(String texto) {
    final n = int.tryParse(texto);
    return n != null && n > 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Formulario')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        // Form agrupa todos los campos y maneja las validaciones juntas
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Campo Nombre
              TextFormField(
                controller: nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nombre obligatorio';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // Campo Edad, solo acepta números
              TextFormField(
                controller: edadController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Edad',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Edad obligatoria';
                  }
                  if (!_esNumeroPositivo(value.trim())) {
                    return 'Edad inválida';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // Campo Correo, validamos que tenga @ para que sea válido
              TextFormField(
                controller: correoController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Correo',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Correo obligatorio';
                  }
                  if (!value.contains('@')) {
                    return 'Correo inválido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // Campo Teléfono (nuevo)
              TextFormField(
                controller: telefonoController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Teléfono',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Teléfono obligatorio';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // Campo Ciudad (nuevo)
              TextFormField(
                controller: ciudadController,
                decoration: const InputDecoration(
                  labelText: 'Ciudad',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ciudad obligatoria';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  // validate() revisa todos los campos, si algo falla regresa false
                  final valido = _formKey.currentState!.validate();
                  if (!valido) return;

                  // Si todo está bien, mandamos los datos a la pantalla de resumen
                  Navigator.pushNamed(
                    context,
                    '/summary',
                    arguments: {
                      'nombre': nombreController.text.trim(),
                      'edad': edadController.text.trim(),
                      'correo': correoController.text.trim(),
                      'telefono': telefonoController.text.trim(),
                      'ciudad': ciudadController.text.trim(),
                    },
                  );
                },
                child: const Text('Enviar'),
              ),
              const SizedBox(height: 10),

              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Regresar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

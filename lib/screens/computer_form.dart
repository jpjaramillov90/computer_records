import 'package:flutter/material.dart';
import '../models/computer.dart';

class ComputerForm extends StatefulWidget {
  final Computer? computer;
  final Function(Computer) onSave;

  const ComputerForm({super.key, this.computer, required this.onSave});

  @override
  State<ComputerForm> createState() => _ComputerFormState();
}

class _ComputerFormState extends State<ComputerForm> {
  final _formKey = GlobalKey<FormState>();
  final _tipoController = TextEditingController();
  final _marcaController = TextEditingController();
  final _cpuController = TextEditingController();
  final _ramController = TextEditingController();
  final _hddController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.computer != null) {
      _tipoController.text = widget.computer!.tipo;
      _marcaController.text = widget.computer!.marca;
      _cpuController.text = widget.computer!.cpu;
      _ramController.text = widget.computer!.ram;
      _hddController.text = widget.computer!.hdd;
    }
  }

  @override
  void dispose() {
    _tipoController.dispose();
    _marcaController.dispose();
    _cpuController.dispose();
    _ramController.dispose();
    _hddController.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final computer = Computer(
        id: widget.computer?.id,
        tipo: _tipoController.text.trim(),
        marca: _marcaController.text.trim(),
        cpu: _cpuController.text.trim(),
        ram: _ramController.text.trim(),
        hdd: _hddController.text.trim(),
      );
      widget.onSave(computer);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.computer != null;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                offset: Offset(0, 2),
                blurRadius: 4,
              ),
            ],
          ),
          child: AppBar(
            title: Text(
              isEditing ? 'Editar Computadora' : 'Agregar Computadora',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            backgroundColor: Colors.transparent,
            iconTheme: const IconThemeData(color: Colors.white),
            elevation: 0,
            centerTitle: true,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _tipoController,
                decoration: const InputDecoration(labelText: 'Tipo'),
                validator: (value) => value!.isEmpty ? 'Ingrese el tipo' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _marcaController,
                decoration: const InputDecoration(labelText: 'Marca'),
                validator: (value) =>
                    value!.isEmpty ? 'Ingrese la marca' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _cpuController,
                decoration: const InputDecoration(labelText: 'CPU'),
                validator: (value) => value!.isEmpty ? 'Ingrese el CPU' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ramController,
                decoration: const InputDecoration(labelText: 'RAM'),
                validator: (value) => value!.isEmpty ? 'Ingrese la RAM' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _hddController,
                decoration: const InputDecoration(labelText: 'HDD'),
                validator: (value) => value!.isEmpty ? 'Ingrese el HDD' : null,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _save,
                  child: Text(isEditing ? 'Actualizar' : 'Guardar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

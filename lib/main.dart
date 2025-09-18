import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Conversor de Unidades',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        fontFamily: 'Roboto',
      ),
      home: const ConversorTemperatura(),
    );
  }
}

class ConversorTemperatura extends StatefulWidget {
  const ConversorTemperatura({super.key});

  @override
  State<ConversorTemperatura> createState() => _ConversorTemperaturaState();
}

class _ConversorTemperaturaState extends State<ConversorTemperatura> {
  final TextEditingController _inputController = TextEditingController();

  final List<String> _unidades = ['Celsius', 'Fahrenheit', 'Kelvin'];

  String _unidadOrigen = 'Celsius';
  String _unidadDestino = 'Fahrenheit';

  String _resultado = '';

  void _convertir() {
    final double? valor = double.tryParse(_inputController.text);
    if (valor == null) {
      setState(() {
        _resultado = 'Entrada inválida';
      });
      return;
    }

    double valorConvertido = 0;

    if (_unidadOrigen == 'Celsius' && _unidadDestino == 'Fahrenheit') {
      valorConvertido = (valor * 9 / 5) + 32;
    } else if (_unidadOrigen == 'Fahrenheit' && _unidadDestino == 'Celsius') {
      valorConvertido = (valor - 32) * 5 / 9;
    } else if (_unidadOrigen == 'Celsius' && _unidadDestino == 'Kelvin') {
      valorConvertido = valor + 273.15;
    } else if (_unidadOrigen == 'Kelvin' && _unidadDestino == 'Celsius') {
      valorConvertido = valor - 273.15;
    } else if (_unidadOrigen == 'Fahrenheit' && _unidadDestino == 'Kelvin') {
      valorConvertido = (valor - 32) * 5 / 9 + 273.15;
    } else if (_unidadOrigen == 'Kelvin' && _unidadDestino == 'Fahrenheit') {
      valorConvertido = (valor - 273.15) * 9 / 5 + 32;
    } else {
      valorConvertido = valor;
    }

    setState(() {
      _resultado = '${valorConvertido.toStringAsFixed(2)} $_unidadDestino';
    });
  }

  void _limpiar() {
    setState(() {
      _inputController.clear();
      _resultado = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversor de Unidades'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              'Conversión de Temperatura',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    TextField(
                      controller: _inputController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Valor a convertir',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        prefixIcon: const Icon(Icons.thermostat_outlined),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Expanded(
                          child: _buildDropdown(_unidadOrigen, (String? newValue) {
                            setState(() {
                              _unidadOrigen = newValue!;
                            });
                          }),
                        ),
                        const SizedBox(width: 10),
                        Icon(Icons.arrow_forward, color: Theme.of(context).colorScheme.secondary),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildDropdown(_unidadDestino, (String? newValue) {
                            setState(() {
                              _unidadDestino = newValue!;
                            });
                          }),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FilledButton.icon(
                  onPressed: _convertir,
                  icon: const Icon(Icons.swap_horiz_rounded),
                  label: const Text('Convertir'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: _limpiar,
                  icon: const Icon(Icons.clear_rounded),
                  label: const Text('Limpiar'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    // Solución 1: Reemplazar withOpacity() por withAlpha()
                    color: Theme.of(context).colorScheme.primary.withAlpha((255 * 0.1).round()),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  _resultado.isNotEmpty ? 'Resultado: $_resultado' : 'El resultado aparecerá aquí',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _resultado.contains('inválida')
                        ? Theme.of(context).colorScheme.error
                        : Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(String value, ValueChanged<String?> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        // Solución 2: Reemplazar surfaceVariant por surfaceContainerHighest
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(15),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          onChanged: onChanged,
          isExpanded: true,
          items: _unidades.map<DropdownMenuItem<String>>((String valor) {
            return DropdownMenuItem<String>(
              value: valor,
              child: Text(valor),
            );
          }).toList(),
        ),
      ),
    );
  }
}
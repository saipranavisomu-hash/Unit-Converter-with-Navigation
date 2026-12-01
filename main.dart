Unit Converter with Navigation
Build a multi-screen converter app: a home menu and separate screens for length, weight and temperature.

Project requirements
Navigator push and pop between screens
Dropdown menus for units
Conversion functions that are tested
A shared converter screen reused for each type
Expected outcome: Learn navigation and reusing screens.
import 'package:flutter/material.dart';

void main() {
  runApp(const ConverterApp());
}

class ConverterApp extends StatelessWidget {
  const ConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Unit Converter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

// Home menu
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Unit Converter')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Choose a Converter',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            converterButton(context, 'Length'),
            converterButton(context, 'Weight'),
            converterButton(context, 'Temperature'),
          ],
        ),
      ),
    );
  }

  Widget converterButton(BuildContext context, String type) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: SizedBox(
        width: 220,
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    ConverterScreen(type: type),
              ),
            );
          },
          child: Text(type),
        ),
      ),
    );
  }
}

// Shared converter screen
class ConverterScreen extends StatefulWidget {
  final String type;

  const ConverterScreen({super.key, required this.type});

  @override
  State<ConverterScreen> createState() =>
      _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final TextEditingController controller =
      TextEditingController();

  String? fromUnit;
  String? toUnit;
  String result = '';

  List<String> get units {
    if (widget.type == 'Length') {
      return ['Meter', 'Kilometer', 'Centimeter', 'Foot'];
    }

    if (widget.type == 'Weight') {
      return ['Kilogram', 'Gram', 'Pound'];
    }

    return ['Celsius', 'Fahrenheit', 'Kelvin'];
  }

  @override
  void initState() {
    super.initState();
    fromUnit = units[0];
    toUnit = units[1];
  }

  // Conversion functions
  double convertLength(double value, String from, String to) {
    double meters = value;

    if (from == 'Kilometer') meters = value * 1000;
    if (from == 'Centimeter') meters = value / 100;
    if (from == 'Foot') meters = value * 0.3048;

    if (to == 'Kilometer') return meters / 1000;
    if (to == 'Centimeter') return meters * 100;
    if (to == 'Foot') return meters / 0.3048;

    return meters;
  }

  double convertWeight(double value, String from, String to) {
    double kg = value;

    if (from == 'Gram') kg = value / 1000;
    if (from == 'Pound') kg = value * 0.45359237;

    if (to == 'Gram') return kg * 1000;
    if (to == 'Pound') return kg / 0.45359237;

    return kg;
  }

  double convertTemperature(
      double value, String from, String to) {
    double celsius = value;

    if (from == 'Fahrenheit') {
      celsius = (value - 32) * 5 / 9;
    }

    if (from == 'Kelvin') {
      celsius = value - 273.15;
    }

    if (to == 'Fahrenheit') {
      return celsius * 9 / 5 + 32;
    }

    if (to == 'Kelvin') {
      return celsius + 273.15;
    }

    return celsius;
  }

  void convert() {
    double? value = double.tryParse(controller.text);

    if (value == null || fromUnit == null || toUnit == null) {
      setState(() {
        result = 'Please enter a valid number';
      });
      return;
    }

    double answer;

    if (widget.type == 'Length') {
      answer = convertLength(value, fromUnit!, toUnit!);
    } else if (widget.type == 'Weight') {
      answer = convertWeight(value, fromUnit!, toUnit!);
    } else {
      answer =
          convertTemperature(value, fromUnit!, toUnit!);
    }

    setState(() {
      result = '$value $fromUnit = '
          '${answer.toStringAsFixed(2)} $toUnit';
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.type} Converter')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              keyboardType:
                  const TextInputType.numberWithOptions(
                      decimal: true, signed: true),
              decoration: const InputDecoration(
                labelText: 'Enter value',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: fromUnit,
              decoration: const InputDecoration(
                labelText: 'From unit',
                border: OutlineInputBorder(),
              ),
              items: units.map((unit) {
                return DropdownMenuItem(
                  value: unit,
                  child: Text(unit),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  fromUnit = value;
                });
              },
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField<String>(
              value: toUnit,
              decoration: const InputDecoration(
                labelText: 'To unit',
                border: OutlineInputBorder(),
              ),
              items: units.map((unit) {
                return DropdownMenuItem(
                  value: unit,
                  child: Text(unit),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  toUnit = value;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: convert,
              child: const Text('Convert'),
            ),

            const SizedBox(height: 20),

            Text(
              result,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

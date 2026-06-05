import 'package:flutter/material.dart';

void main() {
  runApp(const PrimeNumbersApp());
}

class PrimeNumbersApp extends StatelessWidget {
  const PrimeNumbersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Numeros primos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const PrimeNumbersPage(),
    );
  }
}

class PrimeNumbersPage extends StatefulWidget {
  const PrimeNumbersPage({super.key});

  @override
  State<PrimeNumbersPage> createState() => _PrimeNumbersPageState();
}

class _PrimeNumbersPageState extends State<PrimeNumbersPage> {
  final List<int> _primeNumbers = [];

  void _showPrimeNumbers() {
    setState(() {
      _primeNumbers
        ..clear()
        ..addAll(_calculatePrimeNumbersUntil(100));
    });
  }

  List<int> _calculatePrimeNumbersUntil(int limit) {
    final primes = <int>[];

    for (var number = 2; number <= limit; number++) {
      if (_isPrime(number)) {
        primes.add(number);
      }
    }

    return primes;
  }

  bool _isPrime(int number) {
    if (number < 2) {
      return false;
    }

    for (var divisor = 2; divisor * divisor <= number; divisor++) {
      if (number % divisor == 0) {
        return false;
      }
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Numeros primos'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.calculate,
                size: 72,
                color: Colors.indigo,
              ),
              const SizedBox(height: 16),
              const Text(
                'Presiona el boton para mostrar los numeros primos del 1 al 100.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _showPrimeNumbers,
                icon: const Icon(Icons.numbers),
                label: const Text('Mostrar numeros primos'),
              ),
              const SizedBox(height: 24),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: _primeNumbers.isEmpty
                    ? const Text(
                        'Aqui apareceran los resultados.',
                        key: ValueKey('empty'),
                        textAlign: TextAlign.center,
                      )
                    : Text(
                        _primeNumbers.join(', '),
                        key: const ValueKey('results'),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

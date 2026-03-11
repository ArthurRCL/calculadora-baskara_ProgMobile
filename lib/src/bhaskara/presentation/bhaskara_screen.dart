import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../logic/bhaskara_engine.dart';

class BhaskaraScreen extends StatelessWidget {
  const BhaskaraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final engine = context.watch<BhaskaraEngine>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Calculadora de Bhaskara',
          style: TextStyle(fontSize: 16),
        ),
        backgroundColor: Colors.blueGrey,
        toolbarHeight: 35,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Equação: ax² + bx + c = 0',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        labelText: 'Valor de "a"',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                      onChanged: (value) => context.read<BhaskaraEngine>().setA(value),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        labelText: 'Valor de "b"',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                      onChanged: (value) => context.read<BhaskaraEngine>().setB(value),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        labelText: 'Valor de "c"',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                      onChanged: (value) => context.read<BhaskaraEngine>().setC(value),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              if (engine.errorMessage != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red.shade400),
                  ),
                  child: Text(
                    engine.errorMessage!,
                    style: TextStyle(color: Colors.red.shade900, fontWeight: FontWeight.w600),
                    textAlign: TextAlign.center,
                  ),
                )
              else if (engine.deltaResult != null)
                Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Text(
                          'Δ = ${engine.deltaResult}',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                        if (engine.x1Result != null && engine.x2Result != null)
                           Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(
                                'x1 = ${engine.x1Result}',
                                style: const TextStyle(fontSize: 18),
                              ),
                              Text(
                                'x2 = ${engine.x2Result}',
                                style: const TextStyle(fontSize: 18),
                              ),
                            ],
                          ),
                      ],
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

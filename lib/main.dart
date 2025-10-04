import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Counter',
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  final TextEditingController _controller = TextEditingController();
  Timer? _holdTimer;
  bool _isProgrammaticChange = false;

  @override
  void dispose() {
    _holdTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _incrementCounter() {
    setState(() {
      // If the user manually entered a valid integer, consume it once and
      // increment from that value. If the controller currently contains the
      // programmatically-updated counter, treat it as empty for parsing so we
      // continue incrementing the internal `_counter`.
      final text = _isProgrammaticChange ? '' : _controller.text.trim();
      if (text.isNotEmpty) {
        final parsed = int.tryParse(text);
        if (parsed != null) {
          // Start from parsed value and increment once.
          _counter = parsed + 1;
          // Update the input field to reflect the new counter value. Use a
          // flag so the controller change is not treated as user input.
          _isProgrammaticChange = true;
          _controller.text = '$_counter';
          _isProgrammaticChange = false;
          // Clear the controller so subsequent increments use `_counter`.
          // (We keep the field showing the number; clearing here would hide it
          // — instead we leave the programmatic text.)
          return;
        }
      }
      _counter++;
      // Mirror the counter to the input field.
      _isProgrammaticChange = true;
      _controller.text = '$_counter';
      _isProgrammaticChange = false;
    });
  }

  void _startContinuousIncrement() {
    // Immediately increment once, then start a periodic timer for continuous increments
    _incrementCounter();
    _holdTimer?.cancel();
    _holdTimer = Timer.periodic(const Duration(milliseconds: 150), (_) {
      _incrementCounter();
    });
  }

  void _stopContinuousIncrement() {
    _holdTimer?.cancel();
    _holdTimer = null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Counter')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48.0, vertical: 8.0),
              child: TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Start from (enter an integer)',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // Stop any continuous increment, reset counter and clear input
                    _stopContinuousIncrement();
                    setState(() => _counter = 0);
                    _isProgrammaticChange = true;
                    _controller.text = '0';
                    _isProgrammaticChange = false;
                  },
                  child: const Text('Reset'),
                ),
                const SizedBox(width: 12),
                // A button that supports press-and-hold continuous increment.
                Listener(
                  onPointerDown: (_) => _startContinuousIncrement(),
                  onPointerUp: (_) => _stopContinuousIncrement(),
                  onPointerCancel: (_) => _stopContinuousIncrement(),
                  child: ElevatedButton(
                    onPressed: _incrementCounter,
                    child: const Text('Increment'),
                  ),
                ),
              ],
            ),
            const Text('You have pushed the button this many times:'),
            Text('$_counter', key: const Key('counterText'), style: Theme.of(context).textTheme.headlineMedium),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        child: const Icon(Icons.add),
      ),
    );
  }
}

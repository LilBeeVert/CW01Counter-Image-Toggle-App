import 'package:flutter/material.dart';

void main() {
  runApp(const CounterImageToggleApp());
}

class CounterImageToggleApp extends StatefulWidget {
  const CounterImageToggleApp({super.key});

  @override
  State<CounterImageToggleApp> createState() =>
      _CounterImageToggleAppState();
}

class _CounterImageToggleAppState
    extends State<CounterImageToggleApp> {
  bool _isDark = false;

  void _toggleTheme() {
    setState(() => _isDark = !_isDark);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CW1 Counter & Toggle',
      debugShowCheckedModeBanner: false,
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: HomePage(onToggleTheme: _toggleTheme),
    );
  }
}

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const HomePage({super.key, required this.onToggleTheme});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  int _counter = 0;
  int _step = 1;
  bool _isFirstImage = true;

  late final AnimationController _controller;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _fade =
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _incrementCounter(int value) {
    setState(() => _counter += value);
  }

  void _decrementCounter() {
    if (_counter > 0) {
      setState(() => _counter--);
    }
  }

  void _resetCounter() {
    setState(() => _counter = 0);
  }

  void _toggleImage() {
    if (_isFirstImage) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
    setState(() => _isFirstImage = !_isFirstImage);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CW1 Counter & Toggle'),
        actions: [
          IconButton(
            onPressed: widget.onToggleTheme,
            icon: const Icon(Icons.brightness_6),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Counter Display
              Text(
                'Counter: $_counter',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium,
              ),

              const SizedBox(height: 20),

              // Controls
              Text('Current Step: $_step'),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                      onPressed: () => setState(() => _step = 1),
                      child: const Text('+1')),
                  const SizedBox(width: 8),
                  ElevatedButton(
                      onPressed: () => setState(() => _step = 5),
                      child: const Text('+5')),
                  const SizedBox(width: 8),
                  ElevatedButton(
                      onPressed: () => setState(() => _step = 10),
                      child: const Text('+10')),
                ],
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: () => _incrementCounter(_step),
                child: const Text('Increment'),
              ),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed:
                        _counter == 0 ? null : _decrementCounter,
                    child: const Text('Decrement'),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed:
                        _counter == 0 ? null : _resetCounter,
                    child: const Text('Reset'),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // Image with animation
              FadeTransition(
                opacity: _fade,
                child: Image.asset(
                  _isFirstImage
                      ? 'assets/images/image1.png'
                      : 'assets/images/image2.png',
                  width: 180,
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 12),

              ElevatedButton(
                onPressed: _toggleImage,
                child: const Text('Toggle Image'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

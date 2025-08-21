import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Practica de Flutter',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const MenuScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menu')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LayoutScreen())),
              child: const Text('Example layout'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CounterScreen())),
              child: const Text('Example counter'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ListScreen())),
              child: const Text('List dynamic'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CreditsScreen())),
              child: const Text('Créditos'),
            ),
          ],
        ),
      ),
    );
  }
}

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Example layout')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(width: 70, height: 70, color: Colors.red),
                const SizedBox(width: 16),
                Container(width: 70, height: 70, color: Colors.blue),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(10),
              color: Colors.green,
              child: const Text('Texto superpuesto', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 32),
            const ListTile(
              leading: Icon(Icons.menu),
              title: Text('Element 1'),
            ),
            const ListTile(
              leading: Icon(Icons.menu),
              title: Text('Element 2'),
            ),
          ],
        ),
      ),
    );
  }
}

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});
  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Example Counter')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Contador: $counter', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: () => setState(() => counter++), child: const Text('Aumentar')),
                const SizedBox(width: 16),
                ElevatedButton(onPressed: () => setState(() => counter--), child: const Text('disminuir')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});
  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  final List<String> items = List.generate(12, (i) => 'Elemento ${i + 1}');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Example List')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, i) => ListTile(
          leading: const Icon(Icons.menu),
          title: Text(items[i]),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => items.add('Elemento ${items.length + 1}')),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class CreditsScreen extends StatefulWidget {
  const CreditsScreen({super.key});
  @override
  State<CreditsScreen> createState() => _CreditsScreenState();
}

class _CreditsScreenState extends State<CreditsScreen> {
  Color _nameColor = Colors.teal;
  final List<Color> _colors = [Colors.teal, Colors.purple, Colors.red, Colors.blue, Colors.green, Colors.orange];
  int _colorIndex = 0;

  void _changeColor() {
    setState(() {
      _colorIndex = (_colorIndex + 1) % _colors.length;
      _nameColor = _colors[_colorIndex];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Créditos')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Aplicación desarrollada por:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 24),
            Text(
              'DMaTeoG',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: _nameColor,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _changeColor,
              icon: const Icon(Icons.color_lens),
              label: const Text('Cambiar color'),
            ),
          ],
        ),
      ),
    );
  }
}
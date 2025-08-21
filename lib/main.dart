import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const MenuScreen(),
    );
  }
}

// ---------------- MENU ----------------
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu"),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ExampleLayoutScreen()),
              ),
              child: const Text("Example layout"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ExampleCounterScreen()),
              ),
              child: const Text("Example counter"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ExampleListScreen()),
              ),
              child: const Text("List dynamic"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ExampleFormScreen()),
              ),
              child: const Text("Formulario"),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- LAYOUT ----------------
class ExampleLayoutScreen extends StatelessWidget {
  const ExampleLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Example layout"),
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 80, height: 80, color: Colors.red),
              const SizedBox(width: 20),
              Container(width: 80, height: 80, color: Colors.blue),
            ],
          ),
          const SizedBox(height: 20),
          Stack(
            alignment: Alignment.center,
            children: [
              Container(width: 150, height: 60, color: Colors.green),
              const Text(
                "Texto superpuesto",
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const ListTile(
            leading: Icon(Icons.home),
            title: Text("Element 1"),
          ),
          const ListTile(
            leading: Icon(Icons.star),
            title: Text("Element 2"),
          ),
        ],
      ),
    );
  }
}

// ---------------- COUNTER ----------------
class ExampleCounterScreen extends StatefulWidget {
  const ExampleCounterScreen({super.key});

  @override
  State<ExampleCounterScreen> createState() => _ExampleCounterScreenState();
}

class _ExampleCounterScreenState extends State<ExampleCounterScreen> {
  int _counter = 0;

  void _increment() {
    setState(() => _counter++);
  }

  void _decrement() {
    setState(() => _counter--);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Example Counter"),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Contador: $_counter", style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: _increment, child: const Text("Aumentar")),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: _decrement, child: const Text("Disminuir")),
              ],
            )
          ],
        ),
      ),
    );
  }
}

// ---------------- LISTA DINÁMICA ----------------
class ExampleListScreen extends StatefulWidget {
  const ExampleListScreen({super.key});

  @override
  State<ExampleListScreen> createState() => _ExampleListScreenState();
}

class _ExampleListScreenState extends State<ExampleListScreen> {
  List<String> items = List.generate(12, (index) => "Elemento ${index + 1}");

  void _addItem() {
    setState(() {
      items.add("Elemento ${items.length + 1}");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Example List"),
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (_, index) => ListTile(
          leading: const Icon(Icons.list),
          title: Text(items[index]),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addItem,
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ---------------- NUEVA PANTALLA FORMULARIO ----------------
class ExampleFormScreen extends StatefulWidget {
  const ExampleFormScreen({super.key});

  @override
  State<ExampleFormScreen> createState() => _ExampleFormScreenState();
}

class _ExampleFormScreenState extends State<ExampleFormScreen> {
  final TextEditingController _controller = TextEditingController();
  String _textoIngresado = "";

  void _mostrarTexto() {
    setState(() {
      _textoIngresado = _controller.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Formulario"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Escribe algo",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _mostrarTexto,
              child: const Text("Mostrar texto"),
            ),
            const SizedBox(height: 20),
            Text(
              _textoIngresado.isEmpty ? "Nada ingresado aún" : "Ingresaste: $_textoIngresado",
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}

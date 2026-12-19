import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Flutter Demo',
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
    initialRoute: '/',
    routes: {
      '/': (context) => const MyHomePage(),
      '/second': (context) => const SecondScreen(),
    },
  );
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  late Future<String> _statusFuture;

  @override
  void initState() {
    super.initState();
    _statusFuture = loadStatus();
  }

  Future<String> loadStatus() async {
    await Future.delayed(const Duration(seconds: 3));
    return 'Данные успешно загружены';
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Flutter Demo Home Page')),
    body: Center(child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FutureBuilder<String>(
          future: _statusFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            }
            if (snapshot.hasError) return Text('Ошибка: ${snapshot.error}');
            return Text(snapshot.data ?? 'Нет данных');
          },
        ),
        TextButton(onPressed: () => setState(() { _statusFuture = loadStatus(); }), child: const Text('Повторить загрузку')),
        const Text('Значение счётчика:'),
        Text('$_counter', style: Theme.of(context).textTheme.headlineMedium),
        ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/second'), child: const Text('Второй экран')),
      ],
    )),
    floatingActionButton: FloatingActionButton(onPressed: () => setState(() { _counter++; }), child: const Icon(Icons.add)),
  );
}

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Второй экран')),
    body: Center(child: ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Назад'))),
  );
}

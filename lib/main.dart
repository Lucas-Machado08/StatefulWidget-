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
      title: 'Atividade Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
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
  String mensagem = 'Clique no botão para saber mais!';

  void alterarMensagem() {
    setState(() {
      mensagem =
          'Esse filme é de lenda maxima.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Filme Destaque'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Card(
            elevation: 5,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.network(
                    'data:image/jpeg;base64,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',
                    height: 250,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Filme do Pelé',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Filme da maior lenda de todas.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    mensagem,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: alterarMensagem,
                    child: const Text('Ver detalhes'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

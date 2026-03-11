import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const FraseDoDiaApp());
}

class FraseDoDiaApp extends StatelessWidget {
  const FraseDoDiaApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Frase do Dia',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        textTheme: GoogleFonts.latoTextTheme(),
      ),
      home: const FraseDoDiaPage(),
    );
  }
}

class FraseDoDiaPage extends StatefulWidget {
  const FraseDoDiaPage({Key? key}) : super(key: key);

  @override
  State<FraseDoDiaPage> createState() => _FraseDoDiaPageState();
}

class _FraseDoDiaPageState extends State<FraseDoDiaPage> {
  final Random _random = Random();

  final List<String> _frases = [
    "O TCC é complicado mas da para fazer.",
    "Um olho no peixe outro no gato sempre.",
    "Um passo de cada vez transforma destinos.",
    "Criatividade é inteligência se divertindo.",
  ];

  final List<String> imagens = [
    "assets/images/img01.jpeg",
    "assets/images/img02.jpeg",
    "assets/images/img03.jpeg",
    "assets/images/img04.png"
  ];

  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _currentIndex = _random.nextInt(_frases.length);
  }

  void _novaFraseEImagem() {
    int next;
    // Garante que mude (tenta até achar outro índice)
    do {
      next = _random.nextInt(_frases.length);
    } while (next == _currentIndex && _frases.length > 1);

    setState(() {
      _currentIndex = next;
    });
  }

  @override
  Widget build(BuildContext context) {
    final String frase = _frases[_currentIndex];
    final String imagemAtual = imagens[_currentIndex % imagens.length];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Frase do Dia'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          // Espaço vertical entre elementos
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Imagem (linha separada)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  imagemAtual,
                  height: 240,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Frase (linha separada)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                frase,
                textAlign: TextAlign.center, 
                style: GoogleFonts.lexend(
                  textStyle: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                    color: Colors.indigoAccent, 
                    shadows: [
                      Shadow(
                        offset: Offset(0, 1),
                        blurRadius: 2,
                        color: Colors.black26,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                onPressed: _novaFraseEImagem,
                icon: const Icon(Icons.refresh),
                label: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
                  child: Text(
                    'Nova frase',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  elevation: 6,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                ),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
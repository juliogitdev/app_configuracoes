import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  //preferências
  bool _modoEscuro = false;
  String _nomeUsuario = '';
  double _tamanhoFonte = 16.0;

  Future<void> _salvarConfiguracoes() async {
    // 1. Obtemos a instância do SharedPreferences
    final prefs = await SharedPreferences.getInstance();

    // 2. Salvamos cada tipo de dado
    await prefs.setBool('modoEscuro', _modoEscuro);
    await prefs.setString('nomeUsuario', _nomeUsuario);
    await prefs.setDouble('tamanhoFonte', _tamanhoFonte);

    // 3. Mostramos uma mensagem de confirmação
    print('Configurações salvas com sucesso!');
  } 

  Future<void> _carregarConfiguracoes() async {
    // 1. Obtemos a instância do SharedPreferences
    final prefs = await SharedPreferences.getInstance();

    // 2. Carregamos cada dado (com valor padrão caso não exista)
    setState(() {
      _modoEscuro = prefs.getBool('modoEscuro') ?? false;
      _nomeUsuario = prefs.getString('nomeUsuario') ?? '';
      _tamanhoFonte = prefs.getDouble('tamanhoFonte') ?? 16.0;

      // Atualizamos o controller do TextField com o nome carregado
      _nomeController.text = _nomeUsuario;
    });
  }

  @override
  void initState() {
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Configurações',
      theme: _modoEscuro ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Configurações'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Configs'),
            ],
          ),
        ),
      ),
    );
  }
}
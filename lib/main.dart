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

  // controllerr
  final TextEditingController _nomeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadConfigs();
  }

  @override
  void dispose() {
    _nomeController.dispose();
    super.dispose();
  }

  // Carrega os dados
  Future<void> _loadConfigs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _modoEscuro = prefs.getBool('modoEscuro') ?? false;
      _nomeUsuario = prefs.getString('nomeUsuario') ?? '';
      _tamanhoFonte = prefs.getDouble('tamanhoFonte') ?? 16.0;
      _nomeController.text = _nomeUsuario;
    });
  }

  // Salva os dados
  Future<void> _saveConfigs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('modoEscuro', _modoEscuro);
    await prefs.setString('nomeUsuario', _nomeUsuario);
    await prefs.setDouble('tamanhoFonte', _tamanhoFonte);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Configuraçoes salvas com sucesso!')),
      );
    }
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Modo Escuro',
                    style: TextStyle(fontSize: 16),
                  ),
                  Switch(
                    value: _modoEscuro,
                    onChanged: (bool value) {
                      setState(() {
                        _modoEscuro = value;
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // TextField para nome do usuário
              const Text(
                'Nome do Usuário:',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _nomeController,
                decoration: const InputDecoration(
                  hintText: 'Digite seu nome',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                onChanged: (value) {
                  _nomeUsuario = value;
                },
              ),

              const SizedBox(height: 20),

              // Slider para tamanho da fonte
              Text(
                'Tamanho da Fonte: ${_tamanhoFonte.toInt()}',
                style: const TextStyle(fontSize: 16),
              ),
              Slider(
                value: _tamanhoFonte,
                min: 12.0,
                max: 32.0,
                divisions: 20,
                label: _tamanhoFonte.toInt().toString(),
                onChanged: (double value) {
                  setState(() {
                    _tamanhoFonte = value;
                  });
                },
              ),

              const Spacer(),

              // Botão para salvar
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _saveConfigs,
                  child: const Text(
                    'Salvar Configurações',
                    style: TextStyle(fontSize: 16),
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
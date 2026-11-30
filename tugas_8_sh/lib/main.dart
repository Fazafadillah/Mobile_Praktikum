import 'package:flutter/material.dart';
import 'package:tugas_8_sh/theme_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, tema, child) {
        return MaterialApp(
          title: 'Theme Demo',
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: tema.themeMode,
          home: HomePage(),
        );
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _nameController = TextEditingController();

  late ThemeProvider themeProvider;

  @override
  void initState() {
    super.initState();

    themeProvider = Provider.of<ThemeProvider>(context, listen: false);

    themeProvider.addListener(_updateUsernameField);

    _nameController.text = themeProvider.username;
  }

  void _updateUsernameField() {
    if (_nameController.text != themeProvider.username) {
      _nameController.text = themeProvider.username;
    }
  }

  @override
  void dispose() {
    themeProvider.removeListener(_updateUsernameField);
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Theme Setting'), centerTitle: true),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                themeProvider.username.isEmpty
                    ? 'Selamat Datang!'
                    : 'Selamat Datang, ${themeProvider.username}!',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Pengguna',
                  hintText: 'Masukkan nama kamu',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: () {
                  final name = _nameController.text.trim();

                  if (name.isNotEmpty) {
                    themeProvider.saveUsername(name);
                  }
                },
                child: const Text('Simpan Nama'),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Mode Gelap'),

                  Switch(
                    value: themeProvider.isDarkMode,
                    onChanged: (value) {
                      themeProvider.toggleTheme(value);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

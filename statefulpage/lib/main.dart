import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stateful Page',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 0, 255, 60),
        ),
        useMaterial3: true,
      ),
      home: const InteractivePage(),
    );
  }
}

class InteractivePage extends StatefulWidget {
  const InteractivePage({super.key});

  @override
  State<InteractivePage> createState() => _InteractivePageState();
}

class _InteractivePageState extends State<InteractivePage> {
  // === STATE VARIABLES ===
  int _counter = 0;
  bool _isDarkMode = false;
  bool _isFavorite = false;
  double _sliderValue = 50;
  String _selectedMood = 'Senang 😊';

  final List<String> _moods = [
    'Senang 😊',
    'Sedih 😢',
    'Marah 😠',
    'Kaget 😲',
    'Bosan 😑',
  ];

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      if (_counter > 0) _counter--;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  void _toggleDarkMode() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Widget 1: Scaffold
      backgroundColor: _isDarkMode ? Colors.grey[900] : Colors.grey[100],
      appBar: AppBar(
        title: const Text('Stateful Page'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(_isDarkMode ? Icons.light_mode : Icons.dark_mode),
            color: Colors.white,
            onPressed: _toggleDarkMode,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          // Widget 2: Column
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // === SECTION 1: COUNTER ===
            Card(
              // Widget 3: Card
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: _isDarkMode ? Colors.grey[800] : Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Counter',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _isDarkMode ? Colors.white : Colors.indigo,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      // Widget 4: Text
                      '$_counter',
                      style: TextStyle(
                        fontSize: 64,
                        fontWeight: FontWeight.bold,
                        color: _counter == 0 ? Colors.grey : Colors.indigo,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      // Widget 5: Row
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Tombol Kurang
                        ElevatedButton(
                          // Widget 6: ElevatedButton
                          onPressed: _decrementCounter,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            shape: const CircleBorder(),
                            padding: const EdgeInsets.all(16),
                          ),
                          child: const Icon(Icons.remove),
                        ),
                        const SizedBox(width: 16),
                        // Tombol Reset
                        OutlinedButton(
                          onPressed: _resetCounter,
                          child: const Text('Reset'),
                        ),
                        const SizedBox(width: 16),
                        // Tombol Tambah
                        ElevatedButton(
                          onPressed: _incrementCounter,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            shape: const CircleBorder(),
                            padding: const EdgeInsets.all(16),
                          ),
                          child: const Icon(Icons.add),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // === SECTION 2: FAVORITE TOGGLE ===
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: _isDarkMode ? Colors.grey[800] : Colors.white,
              child: ListTile(
                // Widget 7: ListTile
                leading: Icon(
                  _isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: _isFavorite ? Colors.red : Colors.grey,
                  size: 32,
                ),
                title: Text(
                  'Favorit',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: _isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
                subtitle: Text(
                  _isFavorite
                      ? 'Ditambahkan ke favorit ❤️'
                      : 'Belum difavoritkan',
                  style: TextStyle(
                    color: _isDarkMode ? Colors.grey[300] : Colors.grey,
                  ),
                ),
                trailing: Switch(
                  // Widget 8: Switch
                  value: _isFavorite,
                  activeThumbColor: Colors.red,
                  onChanged: (value) {
                    setState(() {
                      _isFavorite = value;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),

            // === SECTION 3: SLIDER ===
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: _isDarkMode ? Colors.grey[800] : Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Volume: ${_sliderValue.toInt()}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _isDarkMode ? Colors.white : Colors.indigo,
                      ),
                    ),
                    Slider(
                      // Widget 9: Slider
                      value: _sliderValue,
                      min: 0,
                      max: 100,
                      divisions: 10,
                      activeColor: Colors.indigo,
                      label: _sliderValue.toInt().toString(),
                      onChanged: (value) {
                        setState(() {
                          _sliderValue = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // === SECTION 4: DROPDOWN MOOD ===
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: _isDarkMode ? Colors.grey[800] : Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mood Hari Ini',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _isDarkMode ? Colors.white : Colors.indigo,
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      // Widget 10: DropdownButtonFormField
                      initialValue: _selectedMood,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        filled: true,
                        fillColor: _isDarkMode
                            ? Colors.grey[700]
                            : Colors.grey[100],
                      ),
                      dropdownColor: _isDarkMode
                          ? Colors.grey[800]
                          : Colors.white,
                      style: TextStyle(
                        color: _isDarkMode ? Colors.white : Colors.black,
                        fontSize: 16,
                      ),
                      items: _moods.map((mood) {
                        return DropdownMenuItem(value: mood, child: Text(mood));
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedMood = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Kamu sedang merasa: $_selectedMood',
                      style: TextStyle(
                        fontSize: 14,
                        color: _isDarkMode ? Colors.grey[300] : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

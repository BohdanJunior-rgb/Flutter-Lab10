import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

// Головний віджет застосунку
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Text previewer',

      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),

        scaffoldBackgroundColor: const Color(0xFFFFF7FF),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFD0BCFF),
          foregroundColor: Colors.black,
          centerTitle: true,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF675080),
            foregroundColor: Colors.white,
          ),
        ),
      ),

      home: const HomeScreen(),
    );
  }
}

// Перший екран — введення тексту
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final TextEditingController controller =
  TextEditingController();

  double fontSize = 16;

  // Перехід на екран попереднього перегляду
  Future<void> openPreview() async {

    FocusScope.of(context).unfocus();

    final bool? result = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(
        builder: (context) => PreviewScreen(
          text: controller.text,
          fontSize: fontSize,
        ),
      ),
    );

    if (!mounted) return;

    String message;

    // Обробка результату повернення
    if (result == true) {
      message = 'Cool!';
    } else if (result == false) {
      message = 'Let’s try something else';
    } else {
      message = "Don't know what to say";
    }

    showResultDialog(message);
  }

  // Діалогове вікно з роботом
  void showResultDialog(String message) {
    showDialog(
      context: context,

      builder: (BuildContext ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFFFFF7FF),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),

          title: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              Image.network(
                'https://emojiisland.com/cdn/shop/products/Robot_Emoji_Icon_abe1111a-1293-4668-bdf9-9ceb05cff58e_large.png?v=1571606090',
                width: 55,
                height: 55,

                // Резервна іконка без інтернету
                errorBuilder: (context, error, stackTrace) {
                  return const Text(
                    '🤖',
                    style: TextStyle(fontSize: 45),
                  );
                },
              ),

              const SizedBox(height: 15),

              Text(
                message,
                textAlign: TextAlign.center,

                style: const TextStyle(
                  fontSize: 22,
                  color: Colors.black,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
              },

              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Text previewer',
          style: TextStyle(fontSize: 20),
        ),
      ),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(15),

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [

                // Поле введення тексту
                TextField(
                  controller: controller,

                  decoration: const InputDecoration(
                    labelText: 'Text',
                    helperText: 'Enter some text',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 15),

                // Повзунок розміру шрифту
                Row(
                  children: [
                    Text(
                      'Font size: ${fontSize.toInt()}',
                      style: const TextStyle(fontSize: 14),
                    ),

                    Expanded(
                      child: Slider(
                        value: fontSize,
                        min: 8,
                        max: 72,
                        divisions: 64,

                        activeColor: const Color(0xFF675080),
                        inactiveColor: const Color(0xFFE5DDE8),

                        onChanged: (value) {
                          setState(() {
                            fontSize = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                // Кнопка переходу
                ElevatedButton(
                  onPressed: openPreview,
                  child: const Text('Preview'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Другий екран — попередній перегляд
class PreviewScreen extends StatelessWidget {

  final String text;
  final double fontSize;

  const PreviewScreen({
    super.key,
    required this.text,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Preview',
          style: TextStyle(fontSize: 20),
        ),

        // Повернення без вибору кнопки
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),

          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [

                // Відображення введеного тексту
                Text(
                  text,
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: fontSize,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    // Повернення результату true
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context, true);
                      },

                      child: const Text('OK'),
                    ),

                    const SizedBox(width: 15),

                    // Повернення результату false
                    OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context, false);
                      },

                      child: const Text('Cancel'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
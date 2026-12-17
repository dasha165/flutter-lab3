import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FirstScreen(),
    );
  }
}

class FirstScreen extends StatefulWidget {
  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final _formKey = GlobalKey<FormState>();
  final _massController = TextEditingController();
  final _radiusController = TextEditingController();
  bool _agreement = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Лабораторная работа'), 
      ),
      body: Container(
        padding: const EdgeInsets.all(10.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              const Text(
                'Масса небесного тела:',
                style: TextStyle(fontSize: 20.0),
              ),
              TextFormField(
                controller: _massController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.isEmpty) return 'Пожалуйста, введите массу';
                  if (double.tryParse(value) == null) {
                    return 'Введите число';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20.0),
              const Text(
                'Радиус небесного тела:',
                style: TextStyle(fontSize: 20.0),
              ),
              TextFormField(
                controller: _radiusController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.isEmpty) return 'Пожалуйста, введите радиус';
                  if (double.tryParse(value) == null) {
                    return 'Введите число';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20.0),
              CheckboxListTile(
                value: _agreement,
                title: new Text(
                  'Я ознакомлен с документом "Согласие на обработку персональных данных"',
                ),
                onChanged: (bool? value) =>
                    setState(() => _agreement = value!),
              ),
              const SizedBox(height: 20.0),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    if (_agreement) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SecondScreen(
                            mass: double.parse(_massController.text),
                            radius: double.parse(_radiusController.text),
                          ),
                        ),
                      );
                    }
                  }
                },
                child: const Text('Проверить'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  final double mass;
  final double radius;

  SecondScreen({required this.mass, required this.radius});

  @override
  Widget build(BuildContext context) {
    final g = 6.674e-11 * mass / (radius * radius);

    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text(
                'Ускорение свободного падения:',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20.0),
              ),
              const SizedBox(height: 20.0),
              Text(
                '${g.toStringAsFixed(3)} м/с²',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30.0),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Закрыть второй экран'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
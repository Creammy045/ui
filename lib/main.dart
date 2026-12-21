import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("REGISTOR"),
      ),
      body: Container(
        padding: EdgeInsets.all(20.0),
        child: ListView(
          children: [
            TextFormField(
              decoration: InputDecoration(
                hintText: 'Product Name',
                prefixIcon: Icon(Icons.verified_user_outlined),
                border: OutlineInputBorder()
                //icon: Icon(Icons.verified_user_outlined)
              ),
            ),

            SizedBox(height: 20),

            TextFormField(
              decoration: InputDecoration(
                hintText: 'Customer Name',
                prefixIcon: Icon(Icons.verified_user_outlined),
                border: OutlineInputBorder()
              ),
            ),

            SizedBox(height: 20),
            
            ElevatedButton(
              onPressed: () {},
              child: const Text("sumbit", style: TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(fixedSize: Size(300, 50)),
            ),    
          ],
        ),
      ),
    );
  }
}

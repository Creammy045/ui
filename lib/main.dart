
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
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
  var _myName = "";
  var _mySalary = "";

  final _nameCon = TextEditingController();
  final _salaryCon = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameCon.addListener(_updateText);
    _salaryCon.addListener(_updateText);
  }

  void _updateText() {
    setState(() {
      _myName = _nameCon.text;
      _mySalary = _salaryCon.text;
    });
  }

  void _updateSalary(val) {
    setState(() {
      _mySalary = val;
    });
  }

  @override
  void dispose() {
    _nameCon.dispose();
    _salaryCon.dispose();
    super.dispose();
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
              controller: _nameCon,
              decoration: InputDecoration(
                hintText: 'Input Name',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
                //icon: Icon(Icons.verified_user_outlined)
              ),
            ),

            SizedBox(height: 20),

            TextFormField(
              // onChanged: (val) {
              //   _updateSalary(val);
              // },
              controller: _salaryCon,
              decoration: InputDecoration(
                hintText: 'Input Salary',
                prefixIcon: Icon(Icons.lock),
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),
            myBtn(context),

            SizedBox(height: 20),
            Text("ชื่อลูกค้า : $_myName", style: TextStyle(fontSize: 20),
            textAlign: TextAlign.center),

            SizedBox(height: 20),
            Text("เงินเดือน : $_mySalary บาท", style: TextStyle(fontSize: 20),
            textAlign: TextAlign.center),

            SizedBox(height: 20),
            myBtn(context),
          ],
        ),
      ),
    );
  }

  ElevatedButton myBtn(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        AlertDialog alert = AlertDialog(
          title: Text("ยืนยันสำเร็จ"),
          content: Text("ชื่อ $_myName เงินเดือน $_mySalary บาท"),
        );

        showDialog(
          context: context,
          builder: (BuildContext context) {
            return alert;
          },
        );

        // child: const Text("sumbit", style: TextStyle(fontSize: 18)),
        // style: ElevatedButton.styleFrom(fixedSize: Size(300, 50)),
      },
      child: const Text("Submit", style: TextStyle(fontSize: 18)),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> {
  final _myBox = Hive.box("bvm_box");
  // write Data
  void writeData() {
    _myBox.put(1, "Akshay");
    print(_myBox.get(1));
    _myBox.put(2, "Rudra");
    print(_myBox.get(2));
    _myBox.put(3, "Dhruva");
    print(_myBox.get(3));
    _myBox.put(4, "Prashanth");
    print(_myBox.get(4));

    _myBox.put(5, ["Akshay", 21, "Rudra", 21, "Dhruva", 21, "Prashanth", 14]);
    print(_myBox.get(5));
  }

  // Read Data
  void readData() {
    print(_myBox.get(1));
    print(_myBox.get(2));
    print(_myBox.get(3));
    print(_myBox.get(4));
    print(_myBox.get(5));
  }

  // Delete Data
  void deleteData() {
    _myBox.delete(1);
    _myBox.delete(2);
    _myBox.delete(3);
    _myBox.delete(4);
    _myBox.delete(5);
    readData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            MaterialButton(
              onPressed: writeData,
              child: const Text('Write'),
              color: Colors.blue[200],
            ),
            MaterialButton(
              onPressed: readData,
              child: const Text('Read'),
              color: Colors.blue[200],
            ),
            MaterialButton(
              onPressed: deleteData,
              child: const Text('Delete'),
              color: Colors.blue[200],
            ),
          ],
        ),
      ),
    );
  }
}

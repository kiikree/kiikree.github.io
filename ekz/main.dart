import 'package:material_ui/material_ui.dart';

void main() {
  print('hi');
  runApp(MaterialApp(home: meow()));
}

class meow extends StatefulWidget {
  //дом
  @override
  createState() {
    return meowState();
  }
}

class meowState extends State {
  //его состояние
  @override
  build(f) {
    return Scaffold(
      body: Container(
        color: Colors.yellow,
        child: ElevatedButton(child: Text("hello"), onPressed: null),
      ),
    );
  }
}

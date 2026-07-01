import 'package:flutter/material.dart';
import 'package:multi_dropdown/multi_dropdown.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  static const String _title = 'Dropdown overflow problem';
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: _title,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.
  // This class is the configuration for the state.
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

final allowedItems = [
  "Apple",
  "Banana",
  "Carrot",
  "Daffodil",
  "Eggplant",
  "Fennel",
  "Gooseberry",
];

final selectedItems = ["Apple", "Carrot"];

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dropdown overflow problem'),
      ),
      body: Center(
        child: MultiDropdown<String>(
          items: allowedItems
              .map((item) => DropdownItem(
                value: item,
                label: item,
                selected: selectedItems.contains(item),
              ))
              .toList(),
          searchEnabled: true,
          dropdownDecoration: const DropdownDecoration(
            expandDirection: ExpandDirection.down,
          ),
        ),
      ),
    );
  }
}

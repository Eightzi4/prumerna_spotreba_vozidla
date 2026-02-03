import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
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

class Refuel {
  var date = DateTime.now();
  var tachometer = 0.0;
  var fuel = 0.0;
  var price = 0.0;
  var notes = "";

  Refuel({required DateTime date, required double tachometer, required double fuel, required double price, required String notes});
}

class _MyHomePageState extends State<MyHomePage> {
  List<Refuel> _refuels = [];
  var _pickedDate = DateTime.now();
  var _pickedDateString = DateTime.now().toString();

  var _tachometerController = TextEditingController();
  var _fuelController = TextEditingController();
  var _priceController = TextEditingController();
  var _notesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            ElevatedButton(
              onPressed: () async {
                var pickedDate = await showDatePicker(
                  context: context,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 100)),
                );

                if (pickedDate != null) {
                  _pickedDate = pickedDate;
                  setState(() {
                    _pickedDateString = _pickedDate.toString();
                  });
                }
              },
              child: Text("Pick date"),
            ),
            Text(_pickedDateString),
            TextField(
              controller: _tachometerController,
              decoration: InputDecoration(labelText: "Tachometer"),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
            ),
            TextField(
              controller: _fuelController,
              decoration: InputDecoration(labelText: "Fuel"),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
            ),
            TextField(
              controller: _priceController,
              decoration: InputDecoration(labelText: "Price"),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
            ),
            TextField(
              controller: _notesController,
              decoration: InputDecoration(labelText: "Notes"),
            ),
            ElevatedButton(onPressed: () {
              var date = _pickedDate;
              var tachometer = double.tryParse(_tachometerController.text);
              var fuel = double.tryParse(_fuelController.text);
              var price = double.tryParse(_priceController.text);
              var notes = _notesController.text;

              if (tachometer == null || fuel == null || price == null) return;

              setState(() {
                _refuels.add(Refuel(date: date, tachometer: tachometer, fuel: fuel, price: price, notes: notes));
              });
            }, child: Text("Add to the list")),
            Flexible(
              child: ListView.builder(
                itemCount: _refuels.length,
                itemBuilder: (context, index) {
                  var e = _refuels[index];
                  
                  var date = e.date;
                  var tachometer = e.tachometer;
                  var fuel = e.fuel;
                  var price = e.price;
                  var notes = e.notes;

                  var formattedRefuel = "$date, $tachometer, $fuel, $price, $notes";
                  return Text(formattedRefuel);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

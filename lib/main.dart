
import 'package:flutter/material.dart';

void main() => runApp(const DeshrajApp());

class Laptop {
  String brand, model, price, processor, ram, storage, warranty;
  Laptop(this.brand, this.model, this.price, this.processor,
      this.ram, this.storage, this.warranty);
}

class DeshrajApp extends StatelessWidget {
  const DeshrajApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Deshraj Computers',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF090E1B),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigoAccent,
          brightness: Brightness.dark,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Laptop> laptops = [];

  Future<void> editLaptop([Laptop? old]) async {
    final fields = List.generate(7, (i) => TextEditingController(
      text: old == null ? '' : [
        old.brand, old.model, old.price, old.processor,
        old.ram, old.storage, old.warranty
      ][i],
    ));

    const labels = [
      'Brand', 'Model', 'Price (₹)', 'Processor',
      'RAM', 'SSD / Storage', 'Warranty / Guarantee'
    ];

    final result = await showDialog<Laptop>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(old == null ? 'Add Laptop' : 'Edit Laptop'),
        backgroundColor: const Color(0xFF17233A),
        content: SingleChildScrollView(
          child: Column(
            children: List.generate(7, (i) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TextField(
                controller: fields[i],
                decoration: InputDecoration(
                  labelText: labels[i],
                  border: const OutlineInputBorder(),
                ),
              ),
            )),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (fields[0].text.trim().isEmpty ||
                  fields[1].text.trim().isEmpty ||
                  fields[2].text.trim().isEmpty) return;
              Navigator.pop(context, Laptop(
                fields[0].text, fields[1].text, fields[2].text,
                fields[3].text, fields[4].text, fields[5].text,
                fields[6].text,
              ));
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    for (final f in fields) {
      f.dispose();
    }

    if (result != null) {
      setState(() {
        if (old == null) {
          laptops.add(result);
        } else {
          laptops[laptops.indexOf(old)] = result;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DESHRAJ COMPUTERS',
          style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF101A30),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => editLaptop(),
        icon: const Icon(Icons.add),
        label: const Text('Add Laptop'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [Color(0xFF3548A8), Color(0xFF176A9E)],
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('WELCOME TO'),
                SizedBox(height: 10),
                Text('Deshraj Computers',
                  style: TextStyle(fontSize: 26,
                    fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Text('Quality • Value • Trust'),
              ],
            ),
          ),
          const SizedBox(height: 25),
          Text('Available Laptops (${laptops.length})',
            style: const TextStyle(fontSize: 21,
              fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          if (laptops.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(30),
                child: Column(
                  children: [
                    Icon(Icons.laptop_mac, size: 65,
                      color: Colors.indigoAccent),
                    SizedBox(height: 12),
                    Text('No Laptops Added Yet'),
                    Text('Tap Add Laptop to create a listing.'),
                  ],
                ),
              ),
            ),
          ...laptops.map((l) => Card(
            color: const Color(0xFF17233A),
            margin: const EdgeInsets.only(bottom: 15),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${l.brand} ${l.model}',
                    style: const TextStyle(fontSize: 19,
                      fontWeight: FontWeight.bold)),
                  Text('₹${l.price}',
                    style: const TextStyle(fontSize: 22,
                      color: Colors.lightBlueAccent)),
                  const Divider(),
                  Text('Processor: ${l.processor}'),
                  Text('RAM: ${l.ram}'),
                  Text('Storage: ${l.storage}'),
                  Text('Warranty: ${l.warranty}'),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => editLaptop(l),
                        child: const Text('Edit'),
                      ),
                      TextButton(
                        onPressed: () => setState(() => laptops.remove(l)),
                        child: const Text('Delete',
                          style: TextStyle(color: Colors.redAccent)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}

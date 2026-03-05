import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: VolumeApp(),
    );
  }
}

class VolumeApp extends StatefulWidget {
  const VolumeApp({super.key});

  @override
  State<VolumeApp> createState() => _VolumeAppState();
}

class _VolumeAppState extends State<VolumeApp> {
  String selectedShape = "Kubus";

  final TextEditingController sisiController = TextEditingController();
  final TextEditingController jariController = TextEditingController();
  final TextEditingController tinggiController = TextEditingController();

  double hasil = 0;

  void hitungVolume() {
    setState(() {
      if (selectedShape == "Kubus") {
        double sisi = double.parse(sisiController.text);
        hasil = pow(sisi, 3).toDouble();
      } else if (selectedShape == "Tabung") {
        double r = double.parse(jariController.text);
        double t = double.parse(tinggiController.text);
        hasil = pi * r * r * t;
      } else if (selectedShape == "Kerucut") {
        double r = double.parse(jariController.text);
        double t = double.parse(tinggiController.text);
        hasil = 1 / 3 * pi * r * r * t;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kalkulator Volume Bangun Ruang"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.purpleAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Card(
            elevation: 10,
            margin: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.calculate,
                    size: 60,
                    color: Colors.deepPurple,
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Pilih Bangun Ruang",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  DropdownButton<String>(
                    value: selectedShape,
                    isExpanded: true,
                    items: ["Kubus", "Tabung", "Kerucut"]
                        .map((shape) => DropdownMenuItem(
                              value: shape,
                              child: Text(shape),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedShape = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  if (selectedShape == "Kubus")
                    TextField(
                      controller: sisiController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Masukkan Sisi",
                        prefixIcon: Icon(Icons.square_foot),
                        border: OutlineInputBorder(),
                      ),
                    ),

                  if (selectedShape != "Kubus") ...[
                    TextField(
                      controller: jariController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Masukkan Jari-jari",
                        prefixIcon: Icon(Icons.circle),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: tinggiController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Masukkan Tinggi",
                        prefixIcon: Icon(Icons.height),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: hitungVolume,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 211, 208, 49),
                        padding: const EdgeInsets.all(15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Hitung Volume",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.shade50,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "Hasil: ${hasil.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 106, 50, 202),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
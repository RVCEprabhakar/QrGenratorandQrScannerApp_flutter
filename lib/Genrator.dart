import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class Genrator extends StatefulWidget {
  const Genrator({super.key});

  @override
  State<Genrator> createState() => _GenratorState();
}

class _GenratorState extends State<Genrator> {
  final TextEditingController urlcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Generate QR Code"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (urlcontroller.text.isNotEmpty)
              QrImageView(
                data: urlcontroller.text,
                size: 200,
              ),
            const SizedBox(height: 20),
            TextField(
              controller: urlcontroller,
              decoration: const InputDecoration(
                hintText: 'Enter text or URL',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                });
              },
              child: const Text("Generate QR Code"),
            ),
          ],
        ),
      ),
    );
  }
}

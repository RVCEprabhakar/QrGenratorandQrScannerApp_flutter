import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';

void main()=>runApp(MaterialApp(
  home: Scan(),

));
class Scan extends StatefulWidget {
  const Scan({super.key});

  @override
  State<Scan> createState() => _ScanState();
}

class _ScanState extends State<Scan> {
  String qrCodeResult = "Not Yet Scanned";
  Future<void> scanR() async {
    try {
      final qrCode = await FlutterBarcodeScanner.scanBarcode(
        '#ff6666', // scanning line color
        'Cancel',  // cancel button text
        true,      // show flash icon
        ScanMode.QR,
      );

      if (!mounted) return;

      setState(() {
        // Handle cancel (-1) separately
        qrCodeResult = (qrCode == '-1') ? "Scan Cancelled" : qrCode;
      });
    } on PlatformException catch (e) {
      setState(() {
        qrCodeResult = "Failed to get platform version";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('$qrCodeResult',
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
            color: Colors.amberAccent,
          ),
          ),
        centerTitle: true,
        backgroundColor: Colors.blue,

      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SizedBox(height: 10.0,),
            Text("Scan QR Code",
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
                color: Colors.amberAccent,
              ),
              ),
            ElevatedButton(
              onPressed: scanR,
              child: Text("Scan QR Code"),
            )
          ],
        ),
      ),

    );
  }
}

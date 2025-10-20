
import 'package:flutter/material.dart';
import 'Scan.dart';
import 'Genrator.dart';


void main()=>runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  home: Home(),
  routes: {
    '/scan':(context)=>Scan(),
    '/generate':(context)=>Genrator(),
  },

));
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("QR Scanner and Generator",
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
            color: Colors.amberAccent,
          ),

        ),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),
          backgroundColor: Colors.blueAccent,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Center(
            child: ElevatedButton(
              onPressed: (){
               setState(() {
                 Navigator.pushNamed(context, '/scan');
               });
              },
              child: Text("Scan QR Code",
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.bold,
                  color: Colors.amberAccent,
                ),
            ),
          )
          ),
          const SizedBox(height: 20),
          Center(
            child: ElevatedButton(
              onPressed: (){
               setState(() {
                 Navigator.pushNamed(context, '/generate');
               });
              },
              child: Text("Generate QR Code",
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.bold,
                  color: Colors.amberAccent,
                )
            )
          ),
          ),
        ],
      ),


    );
  }
}

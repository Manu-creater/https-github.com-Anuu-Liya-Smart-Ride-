import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddServicePage extends StatefulWidget {
  final String vehicleId;

  AddServicePage({required this.vehicleId});

  @override
  _AddServicePageState createState() => _AddServicePageState();
}

class _AddServicePageState extends State<AddServicePage> {

  final typeController = TextEditingController();
  final dateController = TextEditingController();
  final costController = TextEditingController();

  void saveService() async {
    String type = typeController.text;
    String date = dateController.text;
    String cost = costController.text;

    if (type.isEmpty || date.isEmpty || cost.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Fill all fields")),
      );
      return;
    }

    await FirebaseFirestore.instance
        .collection('vehicles')
        .doc(widget.vehicleId)
        .collection('services')
        .add({
      'type': type,
      'date': date,
      'cost': cost,
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Service"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: typeController,
              decoration: InputDecoration(labelText: "Service Type"),
            ),

            TextField(
              controller: dateController,
              decoration: InputDecoration(labelText: "Date"),
            ),

            TextField(
              controller: costController,
              decoration: InputDecoration(labelText: "Cost"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: saveService,
              child: Text("Save Service"),
            )
          ],
        ),
      ),
    );
  }
}
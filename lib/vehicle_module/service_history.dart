import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'add_service.dart';

class ServiceHistoryPage extends StatelessWidget {
  final String vehicleId;
  final String vehicleName;

  const ServiceHistoryPage({
    super.key,
    required this.vehicleId,
    required this.vehicleName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(vehicleName)),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('vehicles')
            .doc(vehicleId)
            .collection('services')
            .snapshots(),
        builder: (context, snapshot) {

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No services yet"));
          }

          var services = snapshot.data!.docs;

          return ListView.builder(
            itemCount: services.length,
            itemBuilder: (context, index) {
              var service = services[index];

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text(service['type']),
                  subtitle: Text("Rs ${service['cost']}"),

                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      await FirebaseFirestore.instance
                          .collection('vehicles')
                          .doc(vehicleId)
                          .collection('services')
                          .doc(service.id)
                          .delete();
                    },
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddServicePage(vehicleId: vehicleId),
            ),
          );
        },
      ),
    );
  }
}
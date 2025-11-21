import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'add_edit_page.dart';

class HomePage extends StatefulWidget{
    const HomePage({super.key});

    @override
    State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>{
  final CollectionReference mahasiswa = 
  FirebaseFirestore.instance.collection('mahasiswa');

  void _deleteData(String docId){
    mahasiswa.doc(docId).delete();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Mahasiswa PA'),
        backgroundColor: Colors.blueAccent,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: mahasiswa.snapshots(), 
        builder: (context, snapshot){
          if(snapshot.hasError){
            return const Center(
              child: Text("Terjadi Kesalahan"));
          }
          if(snapshot.connectionState==ConnectionState.waiting){
            return const Center(
              child: CircularProgressIndicator()
            );
          }
            final data = snapshot.data!.docs;

            if(data.isEmpty){
              return const Center(
                child: Text("Belum Ada Data")
              );
            }
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index){
              final doc = data[index];
              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 10, 
                  vertical: 6
                ),
                child: ListTile(
                  title: Text(doc['nama']),
                  subtitle: Text("Judul: ${doc['judulPA']}\n Prodi:${doc['prodi']}"),
                  isThreeLine: true, 
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.orange),
                        onPressed: (){
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_)=> AddEditPage(
                                  docId: doc.id,
                                  nama: doc['nama'],
                                  judulPA:doc['judulPA'],
                                  prodi: doc['prodi'],
                                ),
                                ),
                                );
                        },
                      ),
                       IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteData(doc.id),
                      ),
                    ],),
                ),
              );
        },
        );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
        MaterialPageRoute(builder: (_)=> const AddEditPage()),
        ),
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add),
        ),
    );
  }
}
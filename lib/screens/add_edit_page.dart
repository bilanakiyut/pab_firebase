import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddEditPage extends StatefulWidget{
    final String? docId;
    final String? nama;
    final String? judulPA;
    final String? prodi;

    const AddEditPage({
        super.key,
        this.docId,
        this.nama,
        this.judulPA,
        this.prodi,
    });

    State<AddEditPage> createState() => _AddEditPageState();
}

class _AddEditPageState extends State<AddEditPage>{
    final _formKey = GlobalKey<FormState>();
    final _namaController = TextEditingController();
    final _judulPAController = TextEditingController();
    final _prodiController = TextEditingController();

    @override

    void initState(){
        super.initState();
        if(widget.docId!=null){
            _namaController.text = widget.nama ??'';
            _judulPAController.text = widget.judulPA ??'';
            _prodiController.text = widget.prodi ??'';
        }
    }

    @override
    void dispose(){
        _namaController.dispose();
        _judulPAController.dispose();
        _prodiController.dispose();
        super.dispose();
    }

    void _saveData() async{
        if(_formKey.currentState!.validate()){
            final mahasiswa = FirebaseFirestore.instance.collection('mahasiswa');

            if(widget.docId==null){
                await mahasiswa.add({
                    'nama': _namaController.text,
                    'judulPA': _judulPAController.text,
                    'prodi': _prodiController.text,
                });
            } else{
                await mahasiswa.doc(widget.docId).update({
                    'nama': _namaController.text,
                    'judulPA': _judulPAController.text,
                    'prodi': _prodiController.text,
                });
            }
            if(mounted) Navigator.pop(context);
        }
    }

    @override
    Widget build(BuildContext context){
        return Scaffold(
            resizeToAvoidBottomInset: true,
            appBar: AppBar(
                title: Text(widget.docId==null
                ?"Tambah Data Mahasiswa"
                :"Edit Data Mahasiswa"),
                backgroundColor: Colors.lightBlue,
            ),
            body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Form(
                    key:_formKey,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                            TextFormField(
                                controller: _namaController,
                                decoration: const InputDecoration(labelText: "Nama"),
                                validator: (value) => 
                                value!.isEmpty ? 'Nama Tidak Boleh Kosong': null,
                            ),
                            const SizedBox(height: 10),
                            TextFormField(
                                controller: _judulPAController,
                                decoration: const InputDecoration(labelText: "Judul PA"),
                                validator: (value) => 
                                value!.isEmpty ? 'Judul PA Tidak Boleh Kosong': null,
                            ),
                            const SizedBox(height: 10),
                            TextFormField(
                                controller: _prodiController,
                                decoration: const InputDecoration(labelText: "Prodi"),
                                validator: (value) => 
                                value!.isEmpty ? 'Prodi Tidak Boleh Kosong': null,
                            ),
                            const SizedBox(height: 20),
                            Center(
                                child:ElevatedButton(
                                    onPressed: _saveData, 
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.lightBlueAccent,
                                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                    ),
                                    child: const Text(
                                        "Simpan",
                                        style: TextStyle(
                                            fontSize: 16
                                        ),
                                    ),
                                    ),
                                     ),
                        ],
                        ),
                        ),
            ),
        );
    }
}


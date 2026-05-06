import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _namaController = TextEditingController();

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Form(
        key: _formKey,
        child: Column(children: [
          Text("Login"),

          TextFormField(
            controller : _namaController,
            decoration : InputDecoration(label: Text("nama")),
          ),
          SizedBox(
            child:ElevatedButton(onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_namaController.text)));
             
            }, child: Text("Login Bang")) ,
            )
        ],),
      )
    );
  }
}
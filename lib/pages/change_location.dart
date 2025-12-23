import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart';
import 'package:identity/pages/loading.dart';

class ChangeLocation extends StatefulWidget {
  const ChangeLocation({super.key});

  @override
  State<ChangeLocation> createState() => _ChangeLocationState();
}

class _ChangeLocationState extends State<ChangeLocation> {
  Map<String, String> param = {};

  String message = "Loading";
  //bool fetched = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        // Check if the widget is still in the tree
        setState(() {
          message = "Loaded successfully"; // Or any other value
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // if (!fetched) {
    //   param = ModalRoute.of(context)!.settings.arguments as Map<String, String>;
    //   userGet();
    //   fetched = true;
    // }

    return Scaffold(
      appBar: AppBar(
        title: Text("Change Location"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      backgroundColor: message == "Loading" ? Colors.black : Colors.white,
      body: message == "Loading"
          ? const Loading()
          : Padding(
              padding: EdgeInsets.all(20.0),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/form');
                    },
                    child: const Text("Register"),
                  ),
                ],
              ),
            ),
    );
  }

  // Future<void> userGet() async {
  //   try {
  //     String x = param["id"]!;

  //     if (x == "") {
  //       setState(() {
  //         message = "id is null";
  //       });

  //       return;
  //     }

  //     Response res = await get(
  //       Uri.parse("http://localhost:8080/user/get?id=$x"),
  //     );

  //     Map<String, dynamic> data = jsonDecode(res.body);

  //     setState(() {
  //       message = data['email'];
  //     });
  //   } catch (e) {
  //     setState(() {
  //       message = "Server Disconnected";
  //     });
  //   }
  // }
}

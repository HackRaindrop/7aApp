import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: MainPage());
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  @override
  void initState() {
    super.initState();
    doStartupStuff();
  }

  Future<void> doStartupStuff() async {
    await doTheThing();
  }

  List<Map<String, dynamic>> cartsList = [];
  Future<void> doTheThing() async {
    final url = Uri.parse('https://dummyjson.com/carts');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      List<Map<String, dynamic>> tempList = [];
      for (final cart in jsonResponse['carts']) {
        tempList.add({
          'userId': cart['userId'],
          'total': cart['total'],
          'products': cart['products'],
        });
      }
      setState(() {
        cartsList = tempList;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Cool App")),
      body: Column(
        spacing: 20,
        children: [
          ElevatedButton(
            onPressed: () async {
              await doTheThing();
            },
            child: Text("Get Some Data"),
          ),
          Expanded(
            child: Container(
              color: Colors.blueGrey,
              child: ListView.builder(
                itemCount: cartsList.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    tileColor: Colors.amber[50],
                    minVerticalPadding: 5,
                    title: Text('User ID: ${cartsList[index]['userId']}'),
                    subtitle: Text(
                      'Products: ${cartsList[index]['products'].length}',
                    ),
                    trailing: Text('\$${cartsList[index]['total']}'),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List photos = [];
  bool loading = false;

  getPhotos() async {
    setState(() => loading = true);

    var response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/photos'),
    );

    if (response.statusCode == 200) {
      setState(() {
        photos = jsonDecode(response.body).take(50).toList(); // only 50 photos
      });
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Photos')),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: getPhotos,
            child: Text('Load Photos'),
          ),
          if (loading) Center(child: CircularProgressIndicator()),
          Expanded(
            child: ListView.builder(
              itemCount: photos.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Image.network(
                    photos[index]['thumbnailUrl'],
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                  title: Text(photos[index]['title']),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

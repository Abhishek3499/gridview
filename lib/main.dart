import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "flutter demo",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.amber),
      home: const MyHomepage(),
    );
  }
}

class MyHomepage extends StatefulWidget {
  const MyHomepage({super.key});

  @override
  State<MyHomepage> createState() => _MyHomepageState();
}

class _MyHomepageState extends State<MyHomepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text(
          "Splitting The app into widgets",
          style: TextStyle(color: Color.fromARGB(255, 12, 6, 6)),
        ),
      ),

      body: Column(
        children: [
          ciritems(), // Top horizontal list
          mobo(), // Middle list
          // ===========================
          // BOTTOM 2 BOXES (RED + YELLOW)
          // ===========================
          Expanded(
            child: Row(
              children: [
                Expanded(child: Container(color: Colors.red)),
                Expanded(child: Container(color: Colors.yellow)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------ ciritems ------------------
class ciritems extends StatelessWidget {
  const ciritems({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Container(
        color: Colors.blue,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 11,
          itemBuilder: (context, index) => Padding(
            padding: EdgeInsets.all(11),
            child: CircleAvatar(backgroundColor: Colors.amber, radius: 40),
          ),
        ),
      ),
    );
  }
}

// ------------------ mobo ------------------
class mobo extends StatelessWidget {
  const mobo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      color: Color.fromARGB(255, 237, 239, 239),
      child: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) => ListTile(
          leading: CircleAvatar(backgroundColor: Colors.deepPurpleAccent),
          title: Text("Name"),
          subtitle: Text("mobile no"),
        ),
      ),
    );
  }
}

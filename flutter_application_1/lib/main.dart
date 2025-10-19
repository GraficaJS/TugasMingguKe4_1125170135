import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Web Grafica jati Sugiyarto',
      debugShowCheckedModeBanner: false,
      color: Colors.amber,
      theme: ThemeData(primarySwatch: Colors.red,),
      home: Scaffold(
        appBar: AppBar(
          title: Text("Halaman Utama"),
          backgroundColor: Colors.amber,
          actions: [
            IconButton(onPressed: () {},
            icon: const Icon(Icons.settings)),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          child: const Icon(Icons.add),
          onPressed: (){
            print("tambah data");
          },
          backgroundColor: Colors.blue,
        ),
        body: Center(child: Text("tekan tombol +")),
        drawer: Drawer(
          child: ListView(
            children: const[
              DrawerHeader(
                decoration: BoxDecoration(color: Colors.blue),
                child: Text('Menu'),
              ),
              ListTile(title: Text('Home')),
              ListTile(title: Text('Profil')),
              ListTile(title: Text('Friends')),
              ListTile(title: Text('Pengaturan')),
            ]
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
            BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
          ],
        ),
      ),
    );
  }
}


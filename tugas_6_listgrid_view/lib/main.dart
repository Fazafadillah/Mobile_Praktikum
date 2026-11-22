import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

final List<Map<String, String>> travelData = [
  {'title': 'Raja Ampat', 'image': 'https://placehold.co/600x400/00BCD4/FFFFFF?text=Raja+Ampat'},
  {'title': 'Bromo', 'image': 'https://placehold.co/600x400/FF9800/FFFFFF?text=Bromo'},
  {'title': 'Danau Toba', 'image': 'https://placehold.co/600x400/4CAF50/FFFFFF?text=Danau+Toba'},
  {'title': 'Borobudur', 'image': 'https://placehold.co/600x400/795548/FFFFFF?text=Borobudur'},
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Katalog Wisata',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Katalog Wisata'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.list), text: 'List View'),
              Tab(icon: Icon(Icons.grid_on), text: 'Grid View'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            buildListView(),
            buildGridView(),
          ],
        ),
      ),
    );
  }
}

// Navigasi ke halaman detail (Tugas Tambahan / Challenge)
void openDetail(BuildContext context, Map<String, String> item) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => DetailPage(item: item)),
  );
}

Widget buildListView() {
  return ListView.builder(
    itemCount: travelData.length,
    itemBuilder: (context, index) {
      final item = travelData[index];
      return Card(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: ListTile(
          leading: Image.network(item['image']!, width: 100, fit: BoxFit.cover),
          title: Text(item['title']!),
          onTap: () => openDetail(context, item),
        ),
      );
    },
  );
}

Widget buildGridView() {
  return GridView.builder(
    padding: const EdgeInsets.all(10),
    itemCount: travelData.length,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
    ),
    itemBuilder: (context, index) {
      final item = travelData[index];
      return Card(
        elevation: 3,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => openDetail(context, item),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Image.network(
                  item['image']!,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  item['title']!,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

// Halaman detail
class DetailPage extends StatelessWidget {
  final Map<String, String> item;

  const DetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item['title']!)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.network(item['image']!, height: 250, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                item['title']!,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Ini adalah halaman detail destinasi wisata. '
                'Tambahkan deskripsi lengkap, lokasi, dan informasi lainnya di sini.',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
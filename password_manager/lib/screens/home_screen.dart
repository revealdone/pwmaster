import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/password_model.dart';
import 'add_password_screen.dart';
import 'password_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<PasswordModel> items = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('passwords');
    if (data != null) {
      final list = jsonDecode(data) as List;
      setState(() {
        items = list.map((e) => PasswordModel.fromMap(e)).toList();
      });
    }
  }

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    final data = jsonEncode(items.map((e) => e.toMap()).toList());
    await prefs.setString('passwords', data);
  }

  void addItem(PasswordModel item) {
    setState(() {
      items.add(item);
    });
    saveData();
  }

  void deleteItem(int index) {
    setState(() {
      items.removeAt(index);
    });
    saveData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Password Manager Sederhana')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddPasswordScreen()),
          );
          if (result != null) addItem(result);
        },
      ),
      body:
          items.isEmpty
              ? const Center(
                child: Text(
                  'Belum ada data password',
                  style: TextStyle(color: Colors.grey),
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: items.length,
                itemBuilder: (_, i) {
                  final item = items[i];
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.vpn_key_outlined),
                      title: Text(
                        item.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(item.username),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PasswordDetailScreen(item: item),
                          ),
                        );
                      },
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => deleteItem(i),
                      ),
                    ),
                  );
                },
              ),
    );
  }
}

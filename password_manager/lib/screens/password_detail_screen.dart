import 'package:flutter/material.dart';
import '../models/password_model.dart';

class PasswordDetailScreen extends StatefulWidget {
  final PasswordModel item;

  const PasswordDetailScreen({super.key, required this.item});

  @override
  State<PasswordDetailScreen> createState() => _PasswordDetailScreenState();
}

class _PasswordDetailScreenState extends State<PasswordDetailScreen> {
  bool showPassword = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Password')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Nama Akun',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(widget.item.title),
                const SizedBox(height: 16),

                const Text(
                  'Username',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(widget.item.username),
                const SizedBox(height: 16),

                const Text(
                  'Password',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        showPassword ? widget.item.password : '••••••••',
                        style: const TextStyle(letterSpacing: 2),
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        showPassword ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          showPassword = !showPassword;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class MainTabPage extends StatefulWidget {
  const MainTabPage({super.key});

  @override
  State<MainTabPage> createState() => _MainTabPageState();
}

class _MainTabPageState extends State<MainTabPage> {
  int _selectedIndex = 0;
  String _username = '';
  String _registerResult = '';
  bool _isLogin = true;

  // Controllers สำหรับ Login/Register
  final TextEditingController _loginUserController = TextEditingController();
  final TextEditingController _loginPassController = TextEditingController();
  final TextEditingController _registerNameController = TextEditingController();
  final TextEditingController _registerUserController = TextEditingController();
  final TextEditingController _registerPassController = TextEditingController();

  void validateLogin(String username, String password) async {
    final url = Uri.parse('http://10.0.2.2:3000/api/auth/login');
    print('Attempting login with $username / $password');
    var response = await http.post(
      url,
      body: jsonEncode({'user_name': username, 'password': password}),
      headers: {HttpHeaders.contentTypeHeader: 'application/json'},
    );
    print(response.statusCode);
    print(response.body); // ดูข้อมูลที่ server ส่งกลับมา
    if (response.statusCode == 200) {
      setState(() {
        _username = username;
        _registerResult = '';
        _selectedIndex = 1; // ไปหน้า Profile หลัง Login
      });
    } else {
      setState(() {
        _registerResult = 'Login failed: ${response.statusCode}';
      });
      // ไม่เปลี่ยนหน้า
    }
  }

  Widget _buildLoginRegister() {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ToggleButtons(
              isSelected: [_isLogin, !_isLogin],
              onPressed: (index) {
                setState(() {
                  _isLogin = index == 0;
                  _registerResult = '';
                });
              },
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text('Login'),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text('Register'),
                ),
              ],
            ),
            const SizedBox(height: 32),
            if (_isLogin) ...[
              TextField(
                controller: _loginUserController,
                decoration: const InputDecoration(labelText: 'Username'),
              ),
              TextField(
                controller: _loginPassController,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  validateLogin(
                    _loginUserController.text,
                    _loginPassController.text,
                  );
                },
                child: const Text('Login'),
              ),
              if (_registerResult.isNotEmpty && _isLogin)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    _registerResult,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
            ] else ...[
              TextField(
                controller: _registerNameController,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              TextField(
                controller: _registerUserController,
                decoration: const InputDecoration(labelText: 'Username'),
              ),
              TextField(
                controller: _registerPassController,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _registerResult =
                        'Register Success: ${_registerNameController.text} (${_registerUserController.text})';
                    _username = _registerUserController.text;
                    _selectedIndex = 1; // ไปหน้า Profile หลัง Register
                  });
                },
                child: const Text('Register'),
              ),
              if (_registerResult.isNotEmpty && !_isLogin)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    _registerResult,
                    style: const TextStyle(color: Colors.green),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildProfile() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Welcome, $_username!', style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 20),
          if (_registerResult.isNotEmpty)
            Text(_registerResult, style: const TextStyle(color: Colors.green)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: _selectedIndex == 0 ? _buildLoginRegister() : _buildProfile(),
    );
  }
}

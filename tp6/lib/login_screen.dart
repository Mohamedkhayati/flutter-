import 'package:flutter/material.dart';
import 'shared/firebase_authentication.dart'; // we'll create this file

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String _message = '';
  bool _isLogin = true;
  final TextEditingController txtUserName = TextEditingController();
  final TextEditingController txtPassword = TextEditingController();
  late FirebaseAuthentication auth;

  @override
  void initState() {
    super.initState();
    auth = FirebaseAuthentication();
  }

  Widget userInput() {
    return Padding(
      padding: EdgeInsets.only(top: 24),
      child: TextFormField(
        controller: txtUserName,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(hintText: 'User Email', icon: Icon(Icons.verified_user)),
      ),
    );
  }

  Widget passwordInput() {
    return Padding(
      padding: EdgeInsets.only(top: 24),
      child: TextFormField(
        controller: txtPassword,
        obscureText: true,
        decoration: InputDecoration(hintText: 'Password', icon: Icon(Icons.enhanced_encryption)),
      ),
    );
  }

  Widget btnMain() {
    String btnText = _isLogin ? 'Log in' : 'Sign up';
    return Padding(
      padding: EdgeInsets.only(top: 24),
      child: SizedBox(
        height: 50,
        child: ElevatedButton(
          child: Text(btnText),
          onPressed: () async {
            setState(() => _message = 'Processing...');
            if (_isLogin) {
              final value = await auth.login(txtUserName.text.trim(), txtPassword.text.trim());
              if (value == null) {
                setState(() => _message = 'Login Error');
              } else {
                setState(() => _message = 'User $value successfully logged in');
                // navigate to home screen or another page
              }
            } else {
              final value = await auth.createUser(txtUserName.text.trim(), txtPassword.text.trim());
              if (value == null) {
                setState(() => _message = 'Registration Error');
              } else {
                setState(() => _message = 'User $value successfully signed up');
              }
            }
          },
        ),
      ),
    );
  }

  Widget btnSecondary() {
    String buttonText = _isLogin ? 'Sign up' : 'Log in';
    return TextButton(
      child: Text(buttonText),
      onPressed: () {
        setState(() {
          _isLogin = !_isLogin;
        });
      },
    );
  }

  Widget txtMessage() {
    return Padding(
      padding: EdgeInsets.only(top: 16),
      child: Text(
        _message,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login Screen'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              bool ok = await auth.logout();
              setState(() {
                _message = ok ? 'User Logged Out' : 'Unable to Log Out';
              });
            },
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.all(36),
        child: ListView(
          children: [
            userInput(),
            passwordInput(),
            btnMain(),
            btnSecondary(),
            txtMessage(),
          ],
        ),
      ),
    );
  }
}

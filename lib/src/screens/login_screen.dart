import 'package:flutter/material.dart';
import '../mixins/validation_mixins.dart';

class LoginScreen extends StatefulWidget {

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with ValidationMixins {
  final formKey = GlobalKey<FormState>();

  String email = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Log In'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.all(20.0),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                emailField(),
                SizedBox(height: 20.0),
                passwordField(),
                SizedBox(height: 40.0),
                submitButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget emailField() {
    return TextFormField(
      // By changing the keyboardType, you request a different keyboard layout
      // from the OS, which avoids the one with the floating toolbar.
      keyboardType: TextInputType
          .visiblePassword, // or TextInputType.text, TextInputType.emailAddress causes a keyboard with a toolbar
      autocorrect: false, // Good practice for email fields
      decoration: InputDecoration(
        labelText: 'Email Address',
        hintText: 'you@example.com',
        border: OutlineInputBorder(),
      ),
      validator: validateEmail, //pass a refrence, () will invoke it
      onSaved: (String? value) {
        // do something with the value
        email = value ?? '';
      },
    );
  }

  Widget passwordField() {
    return TextFormField(
      obscureText: true,
      decoration: InputDecoration(
        labelText: 'Enter Password',
        hintText: 'Password',
        border: OutlineInputBorder(),
      ),
      validator: validatePassword,
      onSaved: (String? value) {
        // do something with the value
        password = value ?? '';
      },
    );
  }

  Widget submitButton() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        minimumSize: Size(double.infinity, 50), //width and height
      ),
      child: Text('Submit'),
      onPressed: () {
        //formKey.currentState?.reset();
        if ((formKey.currentState?.validate() ?? false)) {
          formKey.currentState?.save();
          print('Time to post Email: $email and Password: $password to my API');
        }
      },
    );
  }
}

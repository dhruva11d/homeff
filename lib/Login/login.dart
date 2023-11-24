import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:homeff/main.dart';

class AuthScreen extends StatefulWidget {
  @override
  _AuthScreenState createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  Future<void> _register() async {
    if (_validateForm()) {
      try {
        setState(() {
          _isLoading = true;
        });

        await _auth.createUserWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );

        // Registration successful
        print("Registration successful");

        _navigateToHomePage();
      } catch (e) {
        // Registration failed
        print("Registration failed: $e");
        _showErrorDialog("Registration failed");
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _login(BuildContext context) async {
    if (_validateForm()) {
      try {
        setState(() {
          _isLoading = true;
        });

        await _auth.signInWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );

        // Login successful
        print("Login successful");

        _navigateToHomePage();
      } catch (e) {
        // Login failed
        print("Login failed: $e");
        _showErrorDialog("Login failed");
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  bool _validateForm() {
    if (_emailController.text.trim().isEmpty ||
        _passwordController.text.trim().isEmpty) {
      _showErrorDialog("Please enter both email and password");
      return false;
    }
    return true;
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Error"),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  void _navigateToHomePage() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFf2f2f2), Colors.transparent],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(70.0),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.0),
              ),
              color: Color(0xffD6D6D6),
              elevation: 5.0,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildTextField(
                      controller: _emailController,
                      labelText: 'Email',
                      icon: Icons.email,
                      tetxtColor: Color(0xFF121212),


                    ),
                    SizedBox(height: 10),
                    _buildTextField(
                      controller: _passwordController,
                      labelText: 'Password',
                      icon: Icons.lock,
                      isPassword: true,
                      tetxtColor: Color(0xFF121212),
                    ),
                    SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.teal, Color(0xFF00CCFF)], // Define your gradient colors
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(8.0), // Adjust the border radius as needed
                      ),
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : () => _register(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent, // Set the button background color to transparent
                          shadowColor: Colors.transparent, // Remove the button shadow
                        ),
                        child: Text(
                          'Register',
                          style: TextStyle(color: Colors.white), // Set text color
                        ),
                      ),
                    ),

                    SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.teal, Color(0xFF00CCFF)], // Define your gradient colors
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(8.0), // Adjust the border radius as needed
                      ),

                      child: ElevatedButton(
                        onPressed: _isLoading ? null : () => _login(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent, // Set the button background color to transparent
                          shadowColor: Colors.transparent, // Remove the button shadow
                        ),
                        child: Text('Login'),
                      ),
                    ),
                    if (_isLoading) CircularProgressIndicator(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String labelText,
    required IconData icon,
    bool isPassword = false,
    Color? tetxtColor,

  }) {
    return TextField(

      controller: controller,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Icon(icon,color: Colors.black54,),
        focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color:Colors.cyan)),
        suffixIcon: isPassword
            ? IconButton(
          icon: Icon(Icons.visibility,color: Colors.black54,),
          onPressed: () {
            // Toggle password visibility
            // You can use a TextEditingController and obscureText property for this
            // For simplicity, this example toggles visibility but does not use a TextEditingController
          },
        )
            : null,
      ),
      keyboardType: isPassword ? TextInputType.visiblePassword : TextInputType.emailAddress,
      obscureText: isPassword,

    );
  }
}

void main() {
  runApp(MaterialApp(
    home: AuthScreen(),
  ));
}

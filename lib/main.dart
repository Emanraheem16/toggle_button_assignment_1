import 'package:flutter/material.dart';

// The main function is the entry point for all Flutter apps.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // The title of the app, used by the operating system.
      title: 'Flutter Toggle Assignment',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const ToggleScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ToggleScreen is a StatefulWidget because its content needs to change
// when the user interacts with it (presses the button).
class ToggleScreen extends StatefulWidget {
  const ToggleScreen({super.key});

  @override
  State<ToggleScreen> createState() => _ToggleScreenState();
}

// This is the State class for ToggleScreen widget.
// All the mutable variables and logic for the widget go here.
class _ToggleScreenState extends State<ToggleScreen> {
  // A boolean variable to keep track of the toggle state.
  bool _isToggled = false;

  // The two messages that we will toggle between.
  final String _firstMessage = "Hello, my name is Tanzul Rajput!";
  final String _secondMessage = "You just toggled the message!";

  // This function is called when the button is pressed.
  void _toggleMessage() {

    setState(() {
      // We simply flip the boolean value.
      _isToggled = !_isToggled;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // A colored background
      backgroundColor: Colors.blueGrey[300],

      // AppBar is the header at the top of the screen.
      appBar: AppBar(
        title: const Text('Stateful Widget Toggle Demo'),
        backgroundColor: Colors.teal,
      ),
      // We use a Center widget to center its child widget on the screen.
      body: Center(
        // Column is a layout widget that arranges its children vertically.
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                // If _isToggled is true, show the second message.
                // Otherwise, show the first message.
                _isToggled ? _secondMessage : _firstMessage,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
                textAlign: TextAlign.center,
              ),
            ),

            // A SizedBox is used to create some empty space between widgets.
            const SizedBox(height: 30),

            // Create a button that conveys it is a toggle button
            ElevatedButton(
              onPressed: _toggleMessage,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal, // Button color
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                textStyle: const TextStyle(fontSize: 18),
              ),

              // The child of the button is what's displayed inside it.
              child: const Text('Toggle The Message'),
            ),
          ],
        ),
      ),
    );
  }
}
// main.dart
// In Flutter, the execution of the app starts from the main() function,
// similar to the main function in a C-based language which calls
// UIApplicationMain in iOS.

import 'package:flutter/material.dart';

// The runApp() function takes the given Widget and makes it the root of the
// widget tree. In this case, our root widget is MyApp.
void main() => runApp(MyApp());

// MyApp is a StatelessWidget. In Flutter, almost everything is a widget.
// A StatelessWidget is a widget that describes part of the user interface
// which can’t change over time. Think of it like a basic UIView whose
// properties are set once at initialization.
class MyApp extends StatelessWidget {
  // The build method is where you describe the widget's UI.
  // It's similar to `loadView()` or the way you might configure a view
  // in `viewDidLoad()` in UIKit. The framework calls this method when
  // the widget is inserted into the tree.
  @override
  Widget build(BuildContext context) {
    // MaterialApp is a convenience widget that wraps a number of widgets
    // that are commonly required for material design applications.
    // It's like the basic window and navigation structure for your app.
    return MaterialApp(
      // The `home` property defines the default route of the app.
      // We are using a Scaffold widget here. A Scaffold provides a standard
      // visual layout structure for Material Design apps, including an
      // app bar, a body, and more. It's like a UIViewController with a
      // pre-configured view hierarchy.
      home: Scaffold(
        backgroundColor: Colors.teal,
        // The body of the Scaffold is where the main content goes.
        // We use a SafeArea to ensure our content is not obscured by
        // system intrusions like the notch or the home indicator on iPhones.
        body: SafeArea(
          // The Center widget centers its child.
          child: Column(
            // Column is a layout widget that arranges its children vertically.
            // This is very similar to a vertical UIStackView.
            mainAxisAlignment: MainAxisAlignment.center, // Center children vertically
            children: <Widget>[
              // CircleAvatar is a widget that displays a circular image.
              // It's a specialized widget, like creating a UIImageView,
              // setting the image, and then rounding the corners.
              CircleAvatar(
                radius: 50.0,
                backgroundImage: NetworkImage(
                    'https://placehold.co/100x100/FFFFFF/000000?text=Me'),
              ),
              // Text widget is for displaying strings. It's the equivalent of UILabel.
              Text(
                'Your Name',
                style: TextStyle(
                  fontFamily: 'Pacifico', // Custom fonts need to be added to pubspec.yaml
                  fontSize: 40.0,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'iOS Developer learning Flutter',
                style: TextStyle(
                  fontFamily: 'Source Sans Pro',
                  color: Colors.teal.shade100,
                  fontSize: 20.0,
                  letterSpacing: 2.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // SizedBox is often used for creating gaps between widgets.
              // Here, we use it to create a horizontal divider.
              SizedBox(
                height: 20.0,
                width: 150.0,
                child: Divider(
                  color: Colors.teal.shade100,
                ),
              ),
              // Card is a Material Design widget. It's a panel with slightly
              // rounded corners and a shadow. We'll use it for our contact info.
              // It's like a custom UIView with a layer shadow and corner radius.
              Card(
                margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                child: ListTile(
                  // ListTile is a convenient widget for a fixed-height row
                  // that typically contains some text as well as a leading or
                  // trailing icon. Similar to a basic UITableViewCell.
                  leading: Icon(
                    Icons.phone,
                    color: Colors.teal,
                  ),
                  title: Text(
                    '+1 23 456 7890',
                    style: TextStyle(
                      color: Colors.teal.shade900,
                      fontFamily: 'Source Sans Pro',
                      fontSize: 20.0,
                    ),
                  ),
                ),
              ),
              Card(
                margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.email,
                    color: Colors.teal,
                  ),
                  title: Text(
                    'youremail@example.com',
                    style: TextStyle(
                      fontSize: 20.0,
                      color: Colors.teal.shade900,
                      fontFamily: 'Source Sans Pro',
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.0),
              // This is our "Contact Me" button.
              // ElevatedButton is a Material Design "raised button".
              // The `onPressed` callback is where you'd put the logic to
              // execute when the button is tapped, similar to an @IBAction.
              // If `onPressed` is null, the button will be disabled.
              ElevatedButton(
                onPressed: () {
                  // Action to perform on button press.
                  // For now, we'll just print to the console.
                  print('Contact Me button pressed!');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white, // background color
                  foregroundColor: Colors.teal, // foreground color (text/icon)
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: Text(
                  'Contact Me',
                  style: TextStyle(fontSize: 18.0),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

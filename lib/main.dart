import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:homeff/Login/login.dart';

void main() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      title: 'FApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFFf2f2f2),
      ),
      home: AuthScreen(),
    );
  }
}


class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFf2f2f2),
      appBar: AppBar(
        backgroundColor: Color(0xFFf2f2f2),
        title: Text('App', style: TextStyle(color: Color(0xFF121212))),
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(
                Icons.menu,
              ),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
              color: Color(0xFF121212),
            );
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.account_circle),
            onPressed: () {
              // Add functionality for the user image icon
            },
            color: Color(0xFF121212),
          ),
        ],
      ),
      drawer: Drawer(
        // Add your drawer content here
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'Drawer Header',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              title: Text('Item 1'),
              onTap: () {
                // Add functionality for drawer item 1
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('Item 2'),
              onTap: () {
                // Add functionality for drawer item 2
                Navigator.pop(context);
              },
            ),
            // Add more items as needed
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 80, // Customize the height of Column 1
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0), // Adjust the border radius as needed
                ),
                elevation: 1.0, // Add elevation for a shadow effect
                margin: EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'Home',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.more_horiz),
                      onPressed: () {
                        // Add functionality for the more button
                      },
                    ),
                  ],
                ),
                color: Color(0xFFf2f2f2),
              ),
            ),
            Container(
              decoration: BoxDecoration(color: Color(0xFFf2f2f2)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      // Add functionality for the first clickable card
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Card(
                        elevation: 5.0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        color: Colors.green,
                        child: Container(
                          height: 150,
                          width: MediaQuery.of(context).size.width / 2 - 20.0,
                          child: Center(
                            child: Text('Card 1'),
                          ),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      // Add functionality for the second clickable card
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Card(
                        elevation: 5.0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        color: Colors.blue,
                        child: Container(
                          height: 150,
                          width: MediaQuery.of(context).size.width / 2 - 20.0,
                          child: Center(
                            child: Text('Card 2'),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(color: Color(0xFFf2f2f2)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      // Add functionality for the third clickable card
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Card(
                        elevation: 5.0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        color: Colors.orange,
                        child: Container(
                          height: 150,
                          width: MediaQuery.of(context).size.width / 2 - 20.0,
                          child: Center(
                            child: Text('Card 3'),
                          ),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      // Add functionality for the fourth clickable card
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Card(
                        elevation: 5.0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        color: Colors.purple,
                        child: Container(
                          height: 150,
                          width: MediaQuery.of(context).size.width / 2 - 20.0,
                          child: Center(
                            child: Text('Card 4'),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10,),
            Container(
              height: 200, // Customize the height of Column 3
              color: Colors.blue,
              child: Center(
                child: Text('Column 3'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

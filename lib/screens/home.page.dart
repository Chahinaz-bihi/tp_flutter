import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Home Page",
          style: TextStyle(
            color: Colors.black,
            fontSize: 40,
            fontWeight: FontWeight.w400,
          ),
        ),
        backgroundColor: Colors.pink,
      ),
      body: const Center(
        child: Text(
          textAlign: TextAlign.center,
          "Welcome to the Home",
          style: TextStyle(color: Colors.pink, fontSize: 50),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.pink, Colors.purple, Colors.pinkAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage("images/avatar.png"),
                    radius: 35,
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Bihi Chahinaz",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    "bihichahinaz@gmail.com",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
              },
              leading: const Icon(
                Icons.coronavirus_rounded,
                size: 30,
                color: Colors.greenAccent,
              ),
              title: const Text(
                "Covid Tracker",
                style: TextStyle(color: Colors.black, fontSize: 20),
              ),
            ),
            const Divider(color: Colors.pink, thickness: 3),
            ListTile(
              onTap: () {
                Navigator.pop(context);
              },
              leading: Icon(Icons.chat, size: 30, color: Colors.purple),
              title: Text(
                "Emsi Chatbot",
                style: TextStyle(color: Colors.black, fontSize: 20),
              ),
            ),
            const Divider(color: Colors.pink, thickness: 3),
            ListTile(
              onTap: () {
                Navigator.pop(context);
              },
              leading: const Icon(Icons.person, size: 30, color: Colors.red),
              title: const Text(
                "Profil",
                style: TextStyle(color: Colors.black, fontSize: 20),
              ),
            ),
            const Divider(color: Colors.pink, thickness: 3),
            ListTile(
              onTap: () {
                Navigator.pop(context);
              },
              leading: const Icon(Icons.settings, size: 30, color: Colors.blue),
              title: const Text(
                "setting",
                style: TextStyle(color: Colors.black, fontSize: 20),
              ),
            ),
            const Divider(color: Colors.pink, thickness: 3),
            ListTile(
              onTap: () {
                Navigator.pop(context);
              },
              leading: const Icon(Icons.logout, size: 30, color: Colors.grey),
              title: const Text(
                "Logout",
                style: TextStyle(color: Colors.black, fontSize: 20),
              ),
            ),
            const Divider(color: Colors.pink, thickness: 3),
          ],
        ),
      ),
    );
  }
}

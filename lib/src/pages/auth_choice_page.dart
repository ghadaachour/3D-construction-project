import 'package:flutter/material.dart';
import 'register_page.dart';
import 'login_page.dart';

class AuthChoicePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.blueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.threed_rotation, size: 90, color: Colors.white),
                SizedBox(height: 20),
                Text("Bienvenue",
                    style: TextStyle(fontSize: 32, color: Colors.white)),
                Text("Reconstitution 3D mobile",
                    style: TextStyle(fontSize: 16, color: Colors.white70)),
                SizedBox(height: 40),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.deepPurple,
                    minimumSize: Size(double.infinity, 50),
                  ),
                  onPressed: () {
                    Navigator.push(
                        context, MaterialPageRoute(builder: (_) => RegisterPage()));
                  },
                  child: Text("Créer un compte"),
                ),

                SizedBox(height: 15),

                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.white),
                    minimumSize: Size(double.infinity, 50),
                  ),
                  onPressed: () {
                    Navigator.push(
                        context, MaterialPageRoute(builder: (_) => LoginPage()));
                  },
                  child: Text("Se connecter", style: TextStyle(color: Colors.white)),
                ),
              ],
            )),
      ),
    );
  }
}

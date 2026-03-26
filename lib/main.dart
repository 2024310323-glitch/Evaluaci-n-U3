import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:io';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}

// ---------------- LOGIN ----------------
class LoginScreen extends StatelessWidget {
  final userController = TextEditingController();
  final passController = TextEditingController();

  void login(BuildContext context) {
    if (userController.text == "admin" &&
        passController.text == "1234") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Credenciales incorrectas")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: userController,
              decoration: InputDecoration(labelText: "Usuario"),
            ),
            TextField(
              controller: passController,
              decoration: InputDecoration(labelText: "Contraseña"),
              obscureText: true,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => login(context),
              child: Text("Entrar"),
            )
          ],
        ),
      ),
    );
  }
}

// ---------------- HOME ----------------
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<String> paquetes = ["Paquete 1", "Paquete 2", "Paquete 3"];
  File? imagen;
  String ubicacion = "Sin ubicación";

  final picker = ImagePicker();

  // FOTO
  Future<void> tomarFoto() async {
    final picked = await picker.pickImage(source: ImageSource.camera);

    if (picked != null) {
      setState(() {
        imagen = File(picked.path);
      });
    }
  }

  // GPS
  Future<void> obtenerUbicacion() async {
    LocationPermission permiso = await Geolocator.requestPermission();

    if (permiso == LocationPermission.denied) {
      setState(() {
        ubicacion = "Permiso denegado";
      });
      return;
    }

    Position pos = await Geolocator.getCurrentPosition();

    setState(() {
      ubicacion = "Lat: ${pos.latitude}, Lon: ${pos.longitude}";
    });
  }

  // GUARDAR
  void guardar() {
    print("Ubicación: $ubicacion");
    print("Imagen: ${imagen?.path}");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Datos guardados")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Paquexpress App")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            Text("Paquetes", style: TextStyle(fontSize: 18)),

            ...paquetes.map((p) => ListTile(title: Text(p))).toList(),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: tomarFoto,
              child: Text("Tomar Foto"),
            ),

            if (imagen != null)
              Image.file(imagen!, height: 150),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: obtenerUbicacion,
              child: Text("Obtener GPS"),
            ),

            Text(ubicacion),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: guardar,
              child: Text("Guardar"),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

void main() {
  runApp(MiAplicacion());
}

class MiAplicacion extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: true,

      // Ruta inicial
      initialRoute: '/',

      // Rutas nombradas
      routes: {
        '/': (context) => Ruta1(),
        '/ruta2': (context) => Ruta2(),
        '/ruta3': (context) => Ruta3(),
      },
    );
  }
}

// ==========================
// RUTA 1
// ==========================
class Ruta1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('RUTA 1'),
      ),

      body: Center(
        child: ElevatedButton(
          child: Text('Ir a RUTA 2'),

          onPressed: () {

            // PUSH hacia Ruta 2
            Navigator.pushNamed(context, '/ruta2');

          },
        ),
      ),
    );
  }
}

// ==========================
// RUTA 2
// ==========================
class Ruta2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('RUTA 2'),
      ),

      body: Center(
        child: ElevatedButton(
          child: Text('Ir a RUTA 3'),

          onPressed: () {

            // PUSH hacia Ruta 3
            Navigator.pushNamed(context, '/ruta3');

          },
        ),
      ),
    );
  }
}

// ==========================
// RUTA 3
// ==========================
class Ruta3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('RUTA 3'),
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Center(
            child: ElevatedButton(
              child: Text('Regresar a RUTA 2'),

              onPressed: () {

                // POP hacia Ruta 2
                Navigator.pop(context);

              },
            ),
          ),

          SizedBox(height: 20),

          Center(
            child: ElevatedButton(
              child: Text('Regresar a RUTA 1'),

              onPressed: () {

                // POP hacia Ruta 1
                Navigator.pop(context);
                Navigator.pop(context);

              },
            ),
          ),
        ],
      ),
    );
  }
}
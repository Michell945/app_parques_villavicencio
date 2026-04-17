import 'package:flutter/material.dart';
import '../../../nucleo/tema/colores_app.dart';
import '../../../compartido/widgets/boton_personalizado.dart';
import 'pantalla_reporte.dart';

class HomeScreen extends StatelessWidget {//Widget sin estado que representa la pantalla de inicio de la aplicación
  @override
  Widget build(BuildContext context) {//Método que construye la interfaz de usuario de esta pantalla
    return Scaffold(//Widget que proporciona una estructura básica para la pantalla, con un fondo y un cuerpo
      backgroundColor: AppColors.background,//Color de fondo definido en AppColors

      body: Padding(//Widget que agrega espacio alrededor de su hijo
        padding: const EdgeInsets.all(16.0),//Espacio de 16 píxeles en todos los lados

        child: Column(//Widget que organiza a sus hijos en una columna vertical
          mainAxisAlignment: MainAxisAlignment.center,//Alinea a los hijos en el centro verticalmente
          children: [//Lista de widgets que se mostrarán en la columna

            // Logo
            Icon(Icons.park, size: 80, color: AppColors.primary),
            SizedBox(height: 20),

            Text(
              "RPV",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),

            SizedBox(height: 10),//Espacio vertical de 10 píxeles

            Text(
              "Reporta daños en parques de Villavicencio",
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 40),

            // Botón principal
            CustomButton(
              text: "Reportar daño",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ReportScreen(),
                  ),
                );
              },
            ),

            SizedBox(height: 10),

            // Botón secundario
            OutlinedButton(
              onPressed: () {},
              child: Text("Administrador"),
            )
          ],
        ),
      ),
    );
  }
}
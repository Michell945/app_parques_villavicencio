import 'package:flutter/material.dart';
import '../../nucleo/tema/colores_app.dart';
                                            
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;//Es una propiedad de tipo VoidCallback, que es un tipo de función sin parámetros y sin valor de retorno. Esta función se ejecutará cuando el botón sea presionado.

//constructor
  const CustomButton({
    required this.text,
    required this.onPressed,
  });

  @override//Es una anotación que indica que el método build está sobrescribiendo un método de la clase padre (StatelessWidget).
  Widget build(BuildContext context) {//Es el método build que devuelve un widget. Este método se llama cada vez que el widget necesita ser redibujado.
    return SizedBox(
      width: double.infinity,//Hace que el  boton ocupe todo el ancho disponible


      //Caracteristicas visuales del boton
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          padding: EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),

        onPressed: onPressed,//Asigna la función onPressed al evento de presionar el botón.

        child: Text(
          text,//Muestra el texto que se pasó como propiedad al crear el botón.
          style: TextStyle(fontSize: 16),//Define el estilo del texto, en este caso, establece el tamaño de fuente a 16.
        ),
      ),
    );
  }
}
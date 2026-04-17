import 'dart:io';//Libreria para manejar archivos, necesaria para trabajar con imágenes seleccionadas desde la galería del dispositivo.
import 'package:image_picker/image_picker.dart';//Libreria para seleccionar imágenes desde la galería o la cámara del dispositivo.
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';//Libreria para interactuar con Firestore, la base de datos en la nube de Firebase.

import '../../../nucleo/tema/colores_app.dart';
import '../../../compartido/widgets/boton_personalizado.dart';

class ReportScreen extends StatefulWidget {
  @override
  _ReportScreenState createState() => _ReportScreenState();//Crea el estado mutable para esta pantalla, lo que permite manejar cambios en la interfaz de usuario, como la selección de imágenes y la entrada de texto.
}

class _ReportScreenState extends State<ReportScreen> {//Clase que maneja el estado de la pantalla de reporte, donde se pueden seleccionar imágenes, ingresar texto y guardar el reporte en Firestore.
  File? imagenSeleccionada;//Variable que almacena la imagen seleccionada por el usuario, inicialmente es nula.
  final ImagePicker picker = ImagePicker();//Instancia de ImagePicker para acceder a la galería del dispositivo y seleccionar imágenes.

  final TextEditingController descriptionController = TextEditingController();//Controlador para manejar la entrada de texto en el campo de descripción del daño reportado.

  String selectedDamage = "";//Variable que almacena el tipo de daño seleccionado por el usuario, inicialmente es una cadena vacía.

  // Seleccionar imagen
  Future<void> seleccionarImagen() async {//Función asíncrona que se encarga de abrir la galería del dispositivo para que el usuario seleccione una imagen. Si se selecciona una imagen, se guarda en la variable imagenSeleccionada.
    final XFile? imagen = await picker.pickImage(//Abre la galería del dispositivo para seleccionar una imagen.
      source: ImageSource.gallery,//Indica que la fuente de la imagen es la galería del dispositivo.
      imageQuality: 70,//Reduce la calidad de la imagen para optimizar el tamaño del archivo.
    );

    if (imagen != null) {//Si se selecciona una imagen, se convierte a un objeto File y se guarda en la variable imagenSeleccionada.
      setState(() {
        imagenSeleccionada = File(imagen.path);//Convierte la imagen seleccionada a un objeto File utilizando la ruta de la imagen obtenida del objeto XFile. Luego, se actualiza el estado para reflejar la nueva imagen seleccionada en la interfaz de usuario.
      });
    }
  }

  // Guardar en Firestore
  Future<void> guardarReporte() async {//Función asíncrona que se encarga de guardar el reporte en Firestore. Crea un nuevo documento en la colección 'reportes' con los datos del tipo de daño, descripción, fecha y ruta de la imagen seleccionada. Si el guardado es exitoso, muestra un mensaje de éxito; si ocurre un error, muestra un mensaje de error.
  try {
    await FirebaseFirestore.instance.collection('reportes').add({
      'tipo': selectedDamage,
      'descripcion': descriptionController.text,
      'fecha': FieldValue.serverTimestamp(),
      'imagen': imagenSeleccionada?.path ?? '',
    });

    print("GUARDADO EN FIREBASE");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Reporte guardado en Firebase")),
    );
  } catch (e) {
    print("ERROR AL GUARDAR: $e");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error al guardar")),
    );
  }
}

  @override
  Widget build(BuildContext context) {//Método que construye la interfaz de usuario de la pantalla de reporte, donde se muestra un formulario para seleccionar una imagen, elegir el tipo de daño, ingresar una descripción y enviar el reporte.
    return Scaffold(//Widget que proporciona una estructura básica para la pantalla, con un fondo, una barra de navegación y un cuerpo.
      appBar: AppBar(//Barra de navegación en la parte superior de la pantalla, con un título y un color de fondo definido en AppColors.
        title: Text("Nuevo Reporte"),
        backgroundColor: AppColors.primary,
      ),

      body: SingleChildScrollView(//Widget que permite que el contenido del cuerpo sea desplazable, útil para pantallas con formularios largos o contenido que puede exceder el tamaño de la pantalla.
        padding: const EdgeInsets.all(16.0),//Espacio de 16 píxeles en todos los lados del contenido del cuerpo.

        child: Column(//Widget que organiza a sus hijos en una columna vertical, con alineación al inicio del eje horizontal.
          crossAxisAlignment: CrossAxisAlignment.start,//Alinea a los hijos al inicio del eje horizontal (izquierda).
          children: [//Lista de widgets que se mostrarán en la columna, incluyendo texto, botones y campos de entrada.

            Text("Imagen del daño"),
            SizedBox(height: 10),

            GestureDetector(//Widget que detecta gestos, en este caso, se utiliza para detectar el toque del usuario para seleccionar una imagen. Al tocar el contenedor, se llama a la función seleccionarImagen.
              onTap: seleccionarImagen,
              child: Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: imagenSeleccionada == null
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.camera_alt, size: 40),
                          Text("Seleccionar imagen"),
                        ],
                      )
                    : ClipRRect(//Widget que recorta su hijo con bordes redondeados, en este caso, se utiliza para mostrar la imagen seleccionada con bordes redondeados.
                        borderRadius: BorderRadius.circular(10),
                        child: Image.file(
                          imagenSeleccionada!,
                          fit: BoxFit.cover,
                        ),
                      ),
              ),
            ),

            SizedBox(height: 20),

            Text("Tipo de daño"),
            SizedBox(height: 10),

            Wrap(//Widget que organiza a sus hijos en una línea horizontal y los envuelve a la siguiente línea si no hay suficiente espacio, en este caso, se utiliza para mostrar las opciones de tipo de daño como chips seleccionables.
              spacing: 10,//Espacio horizontal entre los chips.
              children: [
                damageOption("Juegos"),
                damageOption("Basura"),
                damageOption("Iluminación"),
                damageOption("Zonas verdes"),
              ],
            ),

            SizedBox(height: 20),

            Text("Descripción"),
            SizedBox(height: 10),

            TextField(//Widget que permite al usuario ingresar texto, en este caso, se utiliza para ingresar la descripción del daño reportado. El controlador descriptionController se utiliza para manejar el texto ingresado y maxLines limita la cantidad de líneas a 4. La decoración del campo de texto incluye un borde y un texto de sugerencia.
              controller: descriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Describe el daño...",
              ),
            ),

            SizedBox(height: 20),

            CustomButton(
              text: "Enviar reporte",
              onPressed: () async {//Función que se ejecuta al presionar el botón de enviar reporte. Primero, verifica que se haya seleccionado un tipo de daño y que se haya ingresado una descripción. Si falta alguno de estos campos, muestra un mensaje de error. Si todo está completo, llama a la función guardarReporte para guardar el reporte en Firestore y luego muestra un mensaje de éxito. Finalmente, limpia el formulario restableciendo las variables y controladores.

                if (selectedDamage.isEmpty ||
                    descriptionController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Completa todos los campos")),
                  );
                  return;
                }

                await guardarReporte();//Llama a la función guardarReporte para guardar el reporte en Firestore.

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Reporte enviado con éxito")),
                );

                // limpiar formulario
                setState(() {
                  selectedDamage = "";
                  descriptionController.clear();
                  imagenSeleccionada = null;
                });
              },
            )
          ],
        ),
      ),
    );
  }

  Widget damageOption(String text) {//Función que devuelve un widget ChoiceChip para cada opción de tipo de daño. El chip muestra el texto de la opción y se marca como seleccionado si el tipo de daño seleccionado coincide con el texto del chip. Al seleccionar un chip, se actualiza el estado para reflejar el nuevo tipo de daño seleccionado.
    return ChoiceChip(
      label: Text(text),//Texto que se muestra en el chip, que es el tipo de daño.
      selected: selectedDamage == text,//Indica si el chip está seleccionado comparando el tipo de daño seleccionado con el texto del chip.
      onSelected: (value) {//Función que se ejecuta al seleccionar el chip. Actualiza el estado para establecer el tipo de daño seleccionado como el texto del chip.
        setState(() {
          selectedDamage = text;
        });
      },
    );
  }
}
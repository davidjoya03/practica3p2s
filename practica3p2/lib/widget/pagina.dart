import 'package:flutter/material.dart';
import 'package:practica3p2/widget/derecho.dart';
import 'package:practica3p2/widget/izquierdo.dart';
import 'package:practica3p2/widget/centro.dart';

class pagina extends StatefulWidget {
  const pagina({super.key});

  @override
  disenio createState(){
    return disenio();
  }
}
class disenio extends State<pagina> {
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ButtonNavigatorBar',
        style: TextStyle(
          color: Colors.white,
        )
        )
      ),
      body: _index == 0 ? Izquierdo() : (_index == 1 ? Centro() : Derecho()),
      bottomNavigationBar: BottomNavigationBar(
        items:[
          BottomNavigationBarItem(
            backgroundColor: Colors.lightGreen,
            icon: Icon(Icons.airlines),
            label: 'izquierdo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.zoom_out),
            label: 'centro',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.zoom_out),
            label: 'derecho',
          )
          
        ],
        currentIndex: _index,
        selectedItemColor: Colors.deepPurple,
        onTap: (index){
          setState(() {
            index = index;
          
          });
        }
        ),
    );
}
}
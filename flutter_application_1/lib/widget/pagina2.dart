
import 'package:flutter/material.dart';


class Pagina2 extends StatefulWidget{

  final int n1;
  final int n2;
  final int n3;
  final int n4;

  const Pagina2({super.key,
    required this.n1,
    required this.n2,
    required this.n3,
    required this.n4
  });


  @override
  State<StatefulWidget> createState(){
    return Disenio();
  }
}

class Disenio extends State<Pagina2>{
  @override
  
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("Pagina 2",
         style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold
         ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),

      body:Center(
        child: Text("el promedio es: ${(widget.n1 + widget.n2 + widget.n3 +widget.n4) / 4}",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_application_1/widget/pagina2.dart';

class Pagina1 extends StatefulWidget{
  @override
  State<StatefulWidget> createState(){
    return Disenio();
  }
}

class Disenio extends State<Pagina1>{

  final TextEditingController numero1 = TextEditingController();
  final TextEditingController numero2 = TextEditingController();
  final TextEditingController numero3 = TextEditingController();
  final TextEditingController numero4 = TextEditingController();

  void Numeros(){
    final int num1 = int.tryParse(numero1.text) ?? 0;
    final int num2 = int.tryParse(numero2.text) ?? 0;
    final int num3 = int.tryParse(numero3.text) ?? 0;
    final int num4 = int.tryParse(numero4.text) ?? 0;

    setState(() {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => Pagina2(
            n1: num1,
            n2: num2,
            n3: num3,
            n4: num4,
          ),
        ),
      );
    });
  }
 
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("Pagina 1",
         style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold
         ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),

      body: Center(
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                color: const Color.fromARGB(255, 255, 0, 0),
                padding: EdgeInsets.only(left: 5, right: 5, top: 15, bottom: 25),
                width: double.infinity,
                child:Center(
                  child: Text("Examen de Cesar Sanchez",
                    style: TextStyle(
                      fontSize: 30,
                    ),
                  ),
                ),
              ),
            ),

            Expanded(
              flex: 1,
              child: Container(
                color: const Color.fromARGB(255, 10, 187, 48),
                padding: EdgeInsets.only(left: 5, right: 5, top: 15, bottom: 25),
                width: double.infinity,
                child:Center(
                  child:Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Numeros();
                        },
                        child: Text('Ir a la Pagina 2'),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Expanded(
              flex: 3,
              child: Container(
                color: const Color.fromARGB(255, 97, 105, 218),
                padding: EdgeInsets.all(20),
                width: double.infinity,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                  
                      TextField(
                        controller: numero1,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Ingrese el primer numero",
                        ),
                      ),
                  
                      TextField(
                        controller: numero2,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Ingrese el segundo numero",
                        ),
                      ),
                  
                      TextField(
                        controller: numero3,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Ingrese el tercer numero",
                        ),
                      ),

                      TextField(
                        controller: numero4,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Ingrese el cuarto numero",
                        ),
                      ),
                  
                    ],
                  ),
                ),
                
              ),
            ),
          ],
        ),       
      ),
    );
  }
}
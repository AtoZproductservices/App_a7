import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pokedy/screens/pokemon_detals.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var apikey =
      "https://raw.githubusercontent.com/Biuni/PokemonGO-Pokedex/master/pokedex.json";
  List pokedy = [];

  @override
  void initState() {
    super.initState();
    if (mounted) {
      fetchData();
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: -50,
            right: -50,
            child: Image.asset(
              'assets/images/pokeball.png',
              width: 200,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 40,
            left: 15,
            child: Text(
              "Pokedy",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: Colors.grey.shade800,
              ),
            ),
          ),
          Positioned(
            top: 100,
            width: width,
            height: height - 100, // height add kiya hai
            child:
                pokedy
                    .isNotEmpty // check change kiya hai
                ? GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1.4,
                    ),
                    itemCount: pokedy.length,
                    itemBuilder: (context, index) {
                      var type = pokedy[index]['type'][0];
                      return GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => PokeDetails(detail: pokedy[index])));
                        },
                        child: Container(
                          margin: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: type == 'Water'
                                ? Colors.blue.shade500
                                : type == 'Grass'
                                ? Colors.green.shade500
                                : type == 'Fire'
                                ? Colors.red.shade500
                                : type == 'Electric'
                                ? Colors.yellow.shade500
                                : type == 'Rock'
                                ? Colors.grey.shade500
                                : type == 'Ground'
                                ? Colors.brown.shade500
                                : type == 'Psychic'
                                ? Colors.indigo.shade500
                                : type == 'Fighting'
                                ? Colors.orange.shade500
                                : type == 'Bug'
                                ? Colors.lightGreen.shade500
                                : type == 'Ghost'
                                ? Colors.deepPurple.shade500
                                : type == 'Normal'
                                ? Colors.black26
                                : type == 'Poison'
                                ? Colors.deepPurpleAccent.shade400
                                : Colors.pink.shade500,
                            borderRadius: BorderRadius.circular(20),
                            border: Border(
                              left: BorderSide(
                                color: type == 'Water'
                                    ? Colors.blue.shade900
                                    : type == 'Grass'
                                    ? Colors.green.shade900
                                    : type == 'Fire'
                                    ? Colors.red.shade900
                                    : type == 'Electric'
                                    ? Colors.yellow.shade900
                                    : type == 'Rock'
                                    ? Colors.grey.shade900
                                    : type == 'Ground'
                                    ? Colors.brown.shade900
                                    : type == 'Psychic'
                                    ? Colors.indigo.shade900
                                    : type == 'Fighting'
                                    ? Colors.orange.shade900
                                    : type == 'Bug'
                                    ? Colors.lightGreen.shade900
                                    : type == 'Ghost'
                                    ? Colors.deepPurple.shade900
                                    : type == 'Normal'
                                    ? Colors.black87
                                    : type == 'Poison'
                                    ? Colors.deepPurpleAccent
                                    : Colors.pink.shade900,
                                width: 2,
                              ),
                              bottom: BorderSide(
                                color: type == 'Water'
                                    ? Colors.blue.shade900
                                    : type == 'Grass'
                                    ? Colors.green.shade900
                                    : type == 'Fire'
                                    ? Colors.red.shade900
                                    : type == 'Electric'
                                    ? Colors.yellow.shade900
                                    : type == 'Rock'
                                    ? Colors.grey.shade900
                                    : type == 'Ground'
                                    ? Colors.brown.shade900
                                    : type == 'Psychic'
                                    ? Colors.indigo.shade900
                                    : type == 'Fighting'
                                    ? Colors.orange.shade900
                                    : type == 'Bug'
                                    ? Colors.lightGreen.shade900
                                    : type == 'Ghost'
                                    ? Colors.deepPurple.shade900
                                    : type == 'Normal'
                                    ? Colors.black87
                                    : type == 'Poison'
                                    ? Colors.deepPurpleAccent
                                    : Colors.pink.shade900,
                                width: 2,
                              ),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 1,
                                spreadRadius: 0.2,
                                offset: Offset(-2, 2),
                              ),
                            ],
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                right: -15,
                                bottom: -10,
                                child: Image.asset(
                                  'assets/images/pokeball.png',
                                  width: 100,
                                  fit: BoxFit.fitHeight,
                                ),
                              ),
                              Positioned(
                                left: 10,
                                top: 10,
                                child: Text(
                                  pokedy[index]['name'],
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 32,
                                left: 15,
                                child: Container(
                                  padding: EdgeInsets.only(left: 6, right: 6),
                                  decoration: BoxDecoration(
                                    color: Colors.white24,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    type,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                                  Positioned(
                                    bottom: 0,
                                    right: 2,
                                    child: Image.network(
                                      pokedy[index]['img'],
                                      width: width * 0.26,
                                    ),
                                  ),
                            ],
                          ),
                        ),
                      );
                    },
                  )
                : Center(child: CircularProgressIndicator()),
          ),
        ],
      ),
    );
  }

  void fetchData() {
    var url = Uri.http(
      'raw.githubusercontent.com',
      '/Biuni/PokemonGO-Pokedex/master/pokedex.json',
    ); // Uri.parse() ka use kiya hai
    http.get(url).then((value) {
      if (value.statusCode == 200) {
        var decodedData = jsonDecode(value.body);
        setState(() {
          // setState() ke andar update karna best practice hai
          pokedy = decodedData['pokemon'];
        });
      }
    });
  }
}

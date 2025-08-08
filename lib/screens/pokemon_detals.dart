import 'package:flutter/material.dart';

class PokeDetails extends StatefulWidget {
  const PokeDetails({super.key, required this.detail});

  @override
  State<PokeDetails> createState() => _PokeDetailsState();
  final detail;
}

class _PokeDetailsState extends State<PokeDetails> {
  String type = ''; // State variable declare kiya
  var normalText = TextStyle(fontSize: 15,color: Colors.grey.shade500);
  var boldText = TextStyle(fontSize: 15,color: Colors.grey.shade800,fontWeight: FontWeight.bold);

  @override
  void initState() {
    super.initState();
    // initState mein type ko initialize kiya
    type = widget.detail['type'][0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: type == 'Water'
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
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 10,
              left: 10,
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back, size: 25, color: Colors.white),
              ),
            ),
            Positioned(
              top: 30,
              left: 25,
              child: Text(
                widget.detail['name'],
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            Positioned(
              top: 75,
              left: 35,
              child: Container(
                padding: EdgeInsets.only(left: 6, right: 6),
                decoration: BoxDecoration(
                  color: Colors.white30,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  type,
                  style: TextStyle(fontSize: 12, color: Colors.white),
                ),
              ),
            ),
            Positioned(
              top: 70,
              right: -15,
              child: Image.asset(
                'assets/images/pokeball.png',
                width: 150,
                fit: BoxFit.fitHeight,
              ),
            ),
            Positioned(
              top: 90,
              right: 100,
              child: Image.network(
                widget.detail['img'],
                width: 120,
                fit: BoxFit.fitHeight,
              ),
            ),
            Positioned(
              bottom: 0,
              child: Container(
                padding: EdgeInsets.fromLTRB(25, 40, 25, 0),
                height: MediaQuery.of(context).size.height * 0.62,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Row(children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Text('Name',style: normalText),),
                          Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Text('Height',style: normalText),),
                          Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Text('Weight',style: normalText),),
                          Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Text('Spawn Time',style: normalText),),
                          Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Text('Weakness',style: normalText),),
                          Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Text('Evolution',style: normalText),),
                        ],
                      ),
                      SizedBox(width: 10,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Text(widget.detail['name'],style: boldText,),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Text(widget.detail['height'],style: boldText,),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Text(widget.detail['weight'],style: boldText,),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Text(widget.detail['spawn_time'],style: boldText,),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Text('${widget.detail['weaknesses']}'.replaceAll('[','').replaceAll(']',''),style: boldText,),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Text(widget.detail['next_evolution'] != null ? '${widget.detail['next_evolution'][0]['name']}' : 'Upgraded',
                              style: boldText,
                            ),
                          ),
                        ],
                      )
                    ],),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

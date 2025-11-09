import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
  home: LotusCard(),
));

class LotusCard extends StatefulWidget {
  @override
  State<LotusCard> createState() => _LotusCardState();
}

int level = 0; // Start the level of the card from 0

class _LotusCardState extends State<LotusCard> {
  @override
  Widget build(BuildContext conntext) {
    return Scaffold(
      backgroundColor: Colors.black38 ,
      appBar: AppBar(
        title: Text(
          "League of Legends",
          style: TextStyle(
            color: Colors.white,
            fontSize: 25.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black26,
      ),

      floatingActionButton: FloatingActionButton(   // Create a button that increase the level by 1 point every time you press it
          onPressed: () {
           setState(() {
             level += 1;
           });
          },

          child: Icon(Icons.add),   // Put an icon on the action button
          backgroundColor: Colors.amberAccent[200],
      ),

      body: Padding(
          padding: EdgeInsets.fromLTRB(30, 40, 30, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [

              Row(    // Use a Row for the profile icon of the character
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 130,
                    backgroundColor: Colors.amberAccent,
                    backgroundImage: AssetImage(
                      'assets/anime-style-character-with-fire-flames_23-2151152304.avif',
                    ),
                  ),
                ],
              ),

              Padding(    // Using padding and Row inside to set the texts in the right place
                padding: const EdgeInsets.fromLTRB(40, 100, 40, 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      'NAME',
                      style: TextStyle(
                        fontSize: 20.0,
                        color: Colors.white
                      ),
                    ),

                    Text(
                      'LEVEL',
                      style: TextStyle(
                        fontSize: 20.0,
                        color: Colors.white
                      ),
                    )
                  ],
                ),
              ),

              Padding(    // Using padding and Row inside to set the texts in the right place
                padding: const EdgeInsets.fromLTRB(40, 0, 50, 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      'Lotus',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 30.0,
                          color: Colors.amberAccent[200]
                      ),
                    ),

                    Text(
                      '$level',   // The level variable that change the level when you press the button
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 30.0,
                        color: Colors.amberAccent[200]
                      ),
                    )
                  ],
                ),
              ),

              Padding(    // Padding & Row to set the 'abilities' of the character
                padding: const EdgeInsets.fromLTRB(10, 100, 10, 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      child: Image.asset('assets/energetic-anime-battle-stockcake.jpg'),
                    ),

                    Container(
                      width: 100,
                      height: 100,
                      child: Image.asset('assets/dgdftti-2402ff2e-183a-483d-8a1c-53bccf2d43ac.jpg'),
                    ),

                    Container(
                      width: 100,
                      height: 100,
                      child: Image.asset('assets/a45a74f0-24ff-475f-b69e-401827a37139.jpg'),
                    ),
                  ],
                ),
              ),
            ],
          ),
      ),
    );
  }
}
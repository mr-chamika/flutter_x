import 'package:flutter/material.dart';
import 'package:identity/book.dart';
import 'package:identity/components/BookCard.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int age = 0;

  List<Book> list = [
    Book(name: "name 1", author: "author 1"),
    Book(name: "name 2", author: "author 2"),
  ];

  List<String> fav = ["Coding", "MERN Stack", "Gaming"];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          title: Text("NIC Card"),
          centerTitle: true,
          backgroundColor: Colors.grey,
          automaticallyImplyLeading: false,
        ),
        body: Container(
          color: const Color.fromARGB(197, 0, 0, 0),
          child: Padding(
            padding: EdgeInsets.all(30.0),
            child: Column(
              children: [
                Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          //Navigator.pushNamed(context, '/location');
                          Navigator.pushNamed(
                            context,
                            '/location',
                            arguments: {"id": "694400908968d86478d7977d"},
                          );
                        },
                        child: Text("Location"),
                      ),
                      CircleAvatar(
                        backgroundImage: AssetImage("assets/a.jpg"),
                        radius: 40.0,
                      ),
                    ],
                  ),
                ),

                Container(
                  padding: EdgeInsets.fromLTRB(0.0, 10.0, 0.0, 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text("Name", style: TextStyle(color: Colors.grey)),

                      Text(
                        "WKHC Wijsinghe",
                        style: TextStyle(
                          color: Colors.amberAccent,
                          fontSize: 20.0,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.fromLTRB(0.0, 10.0, 0.0, 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text("Age", style: TextStyle(color: Colors.grey)),

                      Text(
                        "$age years old",
                        style: TextStyle(
                          color: Colors.amberAccent,
                          fontSize: 20.0,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.fromLTRB(0.0, 10.0, 0.0, 10.0),
                  child: Row(
                    //crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(Icons.email, color: Colors.grey),
                      SizedBox(width: 10.0),
                      Text(
                        "hasithchamika2001@gmail.com",
                        style: TextStyle(
                          color: Colors.amberAccent,
                          fontSize: 20.0,
                          letterSpacing: 2.0,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.fromLTRB(0.0, 10.0, 0.0, 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text("Favourites", style: TextStyle(color: Colors.grey)),
                      Row(
                        children: fav
                            .map(
                              (item) => Padding(
                                padding: EdgeInsets.fromLTRB(0, 0, 10.0, 0),

                                child: Text(
                                  item,
                                  style: TextStyle(
                                    color: Colors.amberAccent,
                                    fontSize: 20.0,
                                    letterSpacing: 2.0,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.fromLTRB(0.0, 10.0, 0.0, 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text("Books", style: TextStyle(color: Colors.grey)),
                      Column(
                        children: list
                            .map(
                              (card) => Padding(
                                padding: EdgeInsets.fromLTRB(0, 0, 10.0, 0),

                                child: BookCard(
                                  card: card,
                                  delete: () {
                                    setState(() {
                                      list.remove(card);
                                    });
                                  },
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            setState(() {
              age = age + 1;
            });
          },
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}

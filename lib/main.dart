import 'package:flutter/material.dart';

void main(){
  //Affichage d'un widget(apparence)
  runApp (MaterialApp(
    theme: ThemeData(
      //Changement de couleur de ma bottombar
      colorSchemeSeed: Colors.green ,

      //changement de la couleur du background
      scaffoldBackgroundColor: Colors.white,

    ),
      //MaterialApp pour le design
      home: HomePage() //home pour dire la page d'acceuil
  ));

}

//Classe avec statefulWidget( interaction)
class HomePage extends StatefulWidget{
  const HomePage({super.key});

  @override
  State<HomePage> createState() {
    return HomePageStateless();
  }

}

//StatelessWidget est un widget qui met des trucs mais qui ne change rien. Juste stable
class HomePageStateless extends State<HomePage> {

  //int counter = 0;

  //Liste qui va permettre d'avoir le nombre d'elements à afficher
  final List images = [
    "https://www.shutterstock.com/fr/blog/wp-content/uploads/sites/2/2021/03/free-images-1.jpg",
    "https://d3e1m60ptf1oym.cloudfront.net/343714ac-cbf3-4eac-b94e-6f6f8aed6c91/N2014-016-panorama-cascade-langevin_uxga.jpg",
    "https://www.pixelstalk.net/wp-content/uploads/2016/07/3840x2160-Images-Free-Download.jpg",
    "https://images.pexels.com/photos/31010363/pexels-photo-31010363.jpeg?cs=srgb&dl=pexels-optical-chemist-340351297-31010363.jpg&fm=jpg"
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
     // appBar : AppBar(centerTitle: true, title: Text("Mon App"),elevation: 100,),
      //elevation permet de definir la visibilité de l'ombre de la bar(opacité)
      //Center title permet de centrer le titre


      body : Center(child : Text("Whatsapp")),

      //Création des boutons de navigation comme ceux de whatsapp
      bottomNavigationBar: NavigationBar(
        //Modification de l'arrière plan de ma barre
        backgroundColor: Colors.white,
        destinations: [
          NavigationDestination(
              icon: Icon(Icons.message),
              label: "Discussions"
          ),
          NavigationDestination(
              icon: Icon(Icons.filter_tilt_shift),
              label: "Actus"
          ),
          NavigationDestination(
              icon: Icon(Icons.group),
              label: "Communautes"
          ),
          NavigationDestination(
              icon: Icon(Icons.phone),
              label: "Appels"
          ),
        ],
      ),


      //Les listView permet de defiler ou scoller
      //Si on utilise ListView.separated, cela permet de dire comment on veut que les elements soient séparés
      //La méthode separatorBuilder : (context, index){ return Divider();}, permet de separer avec une ligne horizontale
      //body: ListView.builder(

        //Direction de scoll
       // scrollDirection: Axis.horizontal,
        //Nombre d'element à add ou afficher
       // itemCount: images.length,

        //itemBuilder: (context , index){
       //  return   Container(
        //   margin: const EdgeInsets.all(10),
         //  child: Image.network(images[index] , width: 400,) ,
        // ) ;


      //  },


     // ),

      //On a aussi le row comme value de body(de meme que column)
     // body: Column(
       //Controlle des element(alignement)
      // mainAxisAlignment: MainAxisAlignment.start ,
       //Alignement sur l'axe opposé(axe horizontal
      // crossAxisAlignment: CrossAxisAlignment.end ,
     //  children: [
      //   Icon(Icons.thumb_up),
      //   Text("text1"),
        // Text("text2"),
       //  Image.network("https://d3e1m60ptf1oym.cloudfront.net/343714ac-cbf3-4eac-b94e-6f6f8aed6c91/N2014-016-panorama-cascade-langevin_uxga.jpg")
      // ],
    // ),

      //body: Container(
      //  alignment: Alignment.topLeft ,
      //  padding: EdgeInsets.all(50),
      //  margin: EdgeInsets.only(top : 20 , left : 20 , right : 20 , bottom: 20),
      //  width: 400 ,
      //  height: 200 ,
      //  decoration: BoxDecoration(
        //  color: Colors.blue ,
         // borderRadius: BorderRadius.circular(20),
       // ),

          //Quand il y a la decoration, la couleur doit etre à l'interieur
        //Le .only permet de specifier où mettre l'espace

       // child: Text("Page d'acceuil cliquée $counter fois"),
     // ),

      //Bouton flottant
     // floatingActionButton: FloatingActionButton(
        //onPressed: (){
          //Modification de l'etat d'un element lorsqu'on clique sur le bouton
         // setState(() {
         //   counter++;
         // });
      //  },
      //  child: Icon(Icons.add),
    //  ),


      //Scaffold permet de  remplir la partie disponibel(que ce soit une appBar , et autres)
      //Affichage de quelque chose au centre grace au widget
     // Center(
        //Enfant(ce qu'il doit positionner au centre)
      //  child: Text(
       //   "Home Page",
          //Position d'affichage
       //   textDirection : TextDirection.ltr,//ltr : left to right
      //  ),//Ce widget affiche du text

    );
  }


}
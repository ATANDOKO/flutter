import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppli());
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Magazine',
      debugShowCheckedModeBanner: false,
      home: PageAccueil(),
    );
  }
}

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text("Fashon News", style: TextStyle(color: Colors.black)),

        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
            color: Colors.black,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Image(
              image: AssetImage("assets/images/image11.jpg"),

              width: double.infinity,
              height: 550,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),
            const partieTitre(),
            const partieTexte(),
            const partieIcone(),
            const SizedBox(height: 10),
            const partieRubrique(),
            const SizedBox(height: 20),
            const MyWidget(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class partieTitre extends StatelessWidget {
  const partieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Bienvenue au Fashion News ",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5),
          Text(
            "Votre magazine numérique, votre source d'inspiration",
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

class partieTexte extends StatelessWidget {
  const partieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: const Text(
        "Fashion News est bien plus qu'un simple magazine d'information. "
        "C'est votre passerelle vers le monde de la mode, une source inestimable de connaissances et d'actualités. "
        "Nous sélectionnons les meilleurs contenus pour vous éclairer sur les modes mondiales",
        style: TextStyle(fontSize: 14, color: Colors.black87),
        textAlign: TextAlign.justify,
      ),
    );
  }
}

class partieIcone extends StatelessWidget {
  const partieIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 10, top: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          Column(
            children: [
              Icon(Icons.phone, color: Colors.green),
              SizedBox(height: 5),
              Text("TEL", style: TextStyle(color: Colors.black)),
            ],
          ),
          Column(
            children: [
              Icon(Icons.email, color: Colors.green),
              SizedBox(height: 5),
              Text("MAIL", style: TextStyle(color: Colors.black)),
            ],
          ),
          Column(
            children: [
              Icon(Icons.share, color: Colors.green),
              SizedBox(height: 5),
              Text("PARTAGE", style: TextStyle(color: Colors.black)),
            ],
          ),
        ],
      ),
    );
  }
}

class partieRubrique extends StatelessWidget {
  const partieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: const Image(
                image: AssetImage("assets/images/image2.jpg"),
                height: 250,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: const Image(
                image: AssetImage("assets/images/image3.jpg"),
                height: 250,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text('Boîte de dialogue'),
                content: const Text('Ceci est une boîte de dialogue'),
                actions: <Widget>[
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text('Fermer'),
                  ),
                ],
              );
            },
          );
        },
        child: const Text("Cliquer ici", style: TextStyle(color: Colors.black)),
      ),
    );
  }
}

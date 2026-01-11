import 'package:dymmyapp/CartModel.dart';
import 'package:dymmyapp/cartAPI.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',

      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});



  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
cartApi api= cartApi();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
       
        title: Text(widget.title),
      ),
      body: FutureBuilder<List<CartModel>>(future: api.fatch(), builder: (context, snapshot) {
        if(snapshot.connectionState==ConnectionState.waiting){
          return const Center(child: CircularProgressIndicator(),);

        }
        print(snapshot.error);
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));

        }

        if (!snapshot.hasData || snapshot.data == null) {
          return const Center(child: Text('No Data Found'));
        }
        return ListView.builder(
          itemCount: snapshot.data!.length,
          itemBuilder:
            (context, index) {

            final cartData= snapshot.data![index];
            if (cartData.product.isEmpty) {
              return const SizedBox();
            }
            final product =cartData.product[0];

            return Card(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Expanded(flex:1,child: Image.network(product.thumbnail)),
                  SizedBox(width: 10,),
                  Expanded(
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("${product.title}")
                      ],
                    ),
                  )
                ],
              ),
            );
        },);
      },) // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

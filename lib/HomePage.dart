import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ticketbot/AddTask.dart';
import 'package:ticketbot/Database.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var headingsize;
  var bodysize;
  var titlesize;
  var listobjheight;
  var listobjwidth;
  var spaceBetween;
  var alertwidth;
  var alertheight;
  var data = [];
  List<Card> listobjects = [];
  bool items_present = false;


  void fillListObjects()async{
    var records = await Database.getAllData();
    if (records.length > 0){
      items_present = true;
    }
    else{
      return;
    }
    Card listitem;
    for (var x in records){
      listitem = Card(
        child: ListTile(
        title: Text('${x['movie']}',style: const TextStyle(fontWeight: FontWeight.bold),),
        subtitle: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child:Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [SizedBox(child:Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Text('${x['theater']}',),
            Text(DateFormat.yMMMMd('en_US').format(DateTime.parse(x['date'])),),
          ])), const SizedBox(width: 50,),
          SizedBox(child: IconButton(icon: const Icon(Icons.delete),onPressed: () {
                Widget cancel = TextButton(
                    onPressed: () {
                      Navigator.of(context, rootNavigator: true).pop('dialog');
                    },
                    child: const Text('Cancel'));
                Widget ok = TextButton(
                    onPressed: () {
                      Database.removeOneRecord(x['ts']);
                      Navigator.of(context, rootNavigator: true).pop('dialog');
                      AndroidAlarmManager.cancel(x['ts'].hashCode);
                      Navigator.pushAndRemoveUntil(
                          context,
                          //MaterialPageRoute(builder: (context) => HomePage()),
                          PageRouteBuilder(
                            pageBuilder: (context,animation,secondaryAnimation)=>const HomePage(),
                            transitionDuration: const Duration(milliseconds: 2000),
                            transitionsBuilder: (context, animation, secondaryAnimation, child) {
                              return FadeTransition(opacity: animation,child: child);
                            },
                          ),
                          (Route<dynamic> route) => false);
                    },
                    child: const Text('Ok'));
                var alert = AlertDialog(
                    insetPadding: EdgeInsets.fromLTRB(
                        alertwidth, alertheight, alertwidth, alertheight),
                    title: const Text('Confirmation'),
                    content: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Are you sure to delete?',
                        ),
                      ],
                    ),
                    actions: [
                      cancel,
                      ok,
                    ]);
              setState(() {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return alert;
                  },
                );
                });
          },),)])),
      ));
      listobjects.add(listitem);
    }
    setState(() {
      // fills the list
    });
    return;
  }

  void responsiveLayout(BuildContext context){
    if(MediaQuery.of(context).size.width > 600){
      // For Landscape
      if(MediaQuery.of(context).size.height < 501){

      }
      // For Desktop
      else{
        headingsize = 40.0;
        bodysize = 27.0;
        titlesize = 30.0;
        spaceBetween = MediaQuery.of(context).size.height*(1/20);
      }
    }
    // For mobile
    else{
      headingsize = 35.0;
      bodysize = 20.0;
      titlesize = 25.0;
      listobjwidth = MediaQuery.of(context).size.width;
      listobjheight = MediaQuery.of(context).size.height*(3/7);
      spaceBetween = MediaQuery.of(context).size.height*(0.3/20);
      alertwidth = MediaQuery.of(context).size.width*(1/6);
      alertheight = MediaQuery.of(context).size.height*(1.8/5);
    }
    setState(() {
      // sets widget size based on screen size
    });
    return;
  }
  _HomePageState(){fillListObjects();}
  @override
  Widget build(BuildContext context) {
    responsiveLayout(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        titleTextStyle: TextStyle(color: Colors.white,fontSize: titlesize),
        title: const Text('Ticketbot'),

      ),
      body: Center(child:Column(
          children: [
          const Text(''),
          Text(style: TextStyle(fontFamily: 'KanitMedium',fontSize: headingsize),'Welcome,'),
          Text(style: TextStyle(fontFamily: 'KanitMedium',fontSize: bodysize),'your tasks appear here'),
          SizedBox(height: spaceBetween,),
          SizedBox(
            height: listobjheight,
            width: listobjwidth,
            child: items_present?RefreshIndicator(
              onRefresh: () {
          return Future.delayed(const Duration(seconds: 1),()=> Navigator.pushAndRemoveUntil(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      const HomePage(),
                  transitionDuration: const Duration(milliseconds: 1000),
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) {
                    return FadeTransition(opacity: animation, child: child);
                  },
                ),
            (Route<dynamic> route) =>
        false));
        },
              child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              controller: ScrollController(),children: listobjects,), ):
              Image.asset('assets/images/5058432.png')),
          SizedBox(height: spaceBetween,),
          IconButton(
            tooltip: 'add task',
            onPressed: (){
            setState(() {
              Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            const AddTask(),
                        transitionDuration: const Duration(milliseconds: 1000),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                          return FadeTransition(
                              opacity: animation, child: child);
                        },
                      ),
                    );
            });
          }, icon: const Icon(Icons.add,size: 30,color: Colors.deepPurpleAccent,))
        ])),
    );
  }
  
}
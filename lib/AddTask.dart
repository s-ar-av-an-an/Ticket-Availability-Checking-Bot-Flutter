import 'dart:async';
import 'package:ticketbot/HomePage.dart';
import 'package:ticketbot/webScrapper_Ticketnew.dart' as ws;
import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:format/format.dart';
import 'package:intl/intl.dart';
import 'package:ticketbot/BackgroundProcess.dart';
import 'package:ticketbot/Database.dart';

class AddTask extends StatefulWidget {
  const AddTask({super.key});

  static void restartApp(BuildContext context) {
    context.findAncestorStateOfType<_AddTaskState>()?.restartApp();
  }

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  Key key = UniqueKey();

  void restartApp() {
    setState(() {
      key = UniqueKey();
    });
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      key: key,
      appBar: AppBar(
        title: const Text('Add a task',style: TextStyle(color: Colors.white,wordSpacing: 5),),
        backgroundColor: Colors.black,
        leading: BackButton(style: const ButtonStyle(iconColor: MaterialStatePropertyAll(Colors.white)),onPressed: (){
          //return HomePage;
          Navigator.pushAndRemoveUntil(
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
        false);
        },),
      ),
      body:const box1(),
      );
  }
}

class box1 extends StatefulWidget {
  const box1({super.key});
  @override
  State<box1> createState() => _box1State();
}

class _box1State extends State<box1> {
  List<DropDownValueModel> cities = [];
  List<DropDownValueModel> theatres = [const DropDownValueModel(name: '', value: 0)];
  List<DropDownValueModel> movies = [const DropDownValueModel(name: '', value: 0)];
  var theatreLink = {};
  dynamic data = ['','','',DateFormat('yyyy-MM-dd').format(DateTime.now())];
  dynamic theatreLoad = const SizedBox();
  dynamic movieLoad = const SizedBox();
  var errorBox = Container();
  dynamic citybordcolr = Colors.black;
  var theatbordcolr = Colors.black;
  var movbordcolr = Colors.black;
  var dataBox = Container();
  bool cityChosen = false;

  var taskNumber;
  var ContPadding;
  var widgetWidth;
  var widgetHeight;
  var boxHeight;
  var spaceBetween;
  var dateBoxHeight;
  var dateWidgetHeight;
  var dateWidgetWidth;
  var iconSize;
  var spaceBetweenButton;
  var buttonWidth;
  var errboxheight;
  var top;
  var alertheight;
  var alertwidth;
  var topPadding;
  var flag = false;

  AlertDialog alert = AlertDialog();
  

  Future citiesFun ()async{
    // fill all cities in dropdown
    var city = await ws.getAllCities();
    var i = 0;
    List<DropDownValueModel> dropdownlist = [];
    for (var x in city){
      dropdownlist.add(DropDownValueModel(name: x, value: i++));
    }
    cities = dropdownlist;
    flag = true;
    setState(() {
      
    });
    return dropdownlist;
  }
  Future movieFun (String x)async{
    movies = [];
    movieLoad = const SizedBox(width:10,height:10,child: CircularProgressIndicator());
    setState(() {
      // sets loading animation
    });
    var movie = await ws.getAllMovies(x);
    var i = 0;
    List<DropDownValueModel> dropdownlist = [];
    for (var x in movie){
      dropdownlist.add(DropDownValueModel(name: x, value: i++));
    }
    setState(() {
      movieLoad = const SizedBox();
      movies = dropdownlist;
    });
  }
  Future theatresFun (String x)async{
    theatres = [];
    theatreLoad = const SizedBox(width:10,height:10,child: CircularProgressIndicator());
    setState(() {
      // sets loading animation
    });
    var theatre = await ws.getAllTheaters(x);
    var i = 0;
    List<DropDownValueModel> dropdownlist = [];
    theatreLink = theatre;
    for (var x in theatre.keys){
      dropdownlist.add(DropDownValueModel(name: x, value: i++));
    }
    setState(() {
      theatreLoad = const SizedBox();
      theatres = dropdownlist;
    });
  }
  _box1State(){citiesFun();}
  void responsiveLayout(BuildContext context){
    if(MediaQuery.of(context).size.width > 600){
      if(MediaQuery.of(context).size.height < 501){
        // For Landscape
          top = MediaQuery.of(context).size.width*(0.2/10);
          topPadding = top;
          ContPadding = EdgeInsets.fromLTRB(MediaQuery.of(context).size.width*(1/10),topPadding, MediaQuery.of(context).size.width*(1/5), 0);
          widgetWidth = MediaQuery.of(context).size.width*(0.7/5);
          widgetHeight = 20.0;
          boxHeight = MediaQuery.of(context).size.height*(1/10);
          spaceBetween = MediaQuery.of(context).size.height*(1/20);
          dateBoxHeight = MediaQuery.of(context).size.height*(2/10);
          dateWidgetHeight = 30.0;
          dateWidgetWidth = MediaQuery.of(context).size.width*(2.7/5);
          iconSize = 20.0;
          spaceBetweenButton = spaceBetween;
          buttonWidth = MediaQuery.of(context).size.width*(1/3);
          errboxheight = MediaQuery.of(context).size.width*(0.2/10);
          alertwidth = MediaQuery.of(context).size.width*(1/6);
          alertheight = MediaQuery.of(context).size.height*(1/10);
      }
      // For desktop
      else{
        top = MediaQuery.of(context).size.width*(0.2/10);
        topPadding = top;
        ContPadding = EdgeInsets.fromLTRB(MediaQuery.of(context).size.width*(1/10),topPadding, MediaQuery.of(context).size.width*(1/5), 0);
        widgetWidth = MediaQuery.of(context).size.width*(3/5);
        widgetHeight = 30.0;
        boxHeight = MediaQuery.of(context).size.height*(1/10);
        spaceBetween = MediaQuery.of(context).size.height*(1/20);
        dateBoxHeight = MediaQuery.of(context).size.height*(2/10);
        dateWidgetHeight = 70.0;
        dateWidgetWidth = MediaQuery.of(context).size.width*(3.1/5);
        iconSize = 24.0;
        spaceBetweenButton = spaceBetween;
        buttonWidth = MediaQuery.of(context).size.width*(1/4);
        errboxheight = MediaQuery.of(context).size.width*(0.2/10);
        alertwidth = MediaQuery.of(context).size.width*(1/6);
        alertheight = MediaQuery.of(context).size.height*(1/10);
      }
    }
    // For mobile
    else{
        top = MediaQuery.of(context).size.width*(1/10);
        topPadding = top;
        ContPadding = EdgeInsets.fromLTRB(MediaQuery.of(context).size.width*(1/10),topPadding, MediaQuery.of(context).size.width*(1/5), 0);
        widgetWidth = MediaQuery.of(context).size.width*(3/5);
        widgetHeight = 30.0;
        boxHeight = MediaQuery.of(context).size.height*(1/10);
        spaceBetween = MediaQuery.of(context).size.height*(0.3/20);
        dateBoxHeight = MediaQuery.of(context).size.height*(2/10);
        dateWidgetHeight = 70.0;
        dateWidgetWidth = MediaQuery.of(context).size.width*(3.1/5);
        iconSize = 24;
        spaceBetweenButton = MediaQuery.of(context).size.height*(0.1/20);
        buttonWidth = MediaQuery.of(context).size.width*(1/2);
        errboxheight = MediaQuery.of(context).size.width*(1/10);
        alertwidth = MediaQuery.of(context).size.width*(1/6);
        alertheight = MediaQuery.of(context).size.height*(2/8);
    }
      setState(() {
        // sets widget size based on screen size
      });
      return;
  }

  @override
  Widget build(BuildContext context) {
    if (flag){
      responsiveLayout(context);
      return WillPopScope(
        onWillPop: ()async{
            //return HomePage;
            Navigator.pushAndRemoveUntil(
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
                (Route<dynamic> route) => false);
          return true;
        },
        child: Container(
        padding: ContPadding,
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: SingleChildScrollView (
          child:Column(children: [
            errorBox,
            SizedBox( 
              height: boxHeight,
              width: MediaQuery.of(context).size.width,
              child: 
                Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                const Text('① Choose a city:',style: TextStyle(wordSpacing: 5,fontWeight: FontWeight.bold,fontFamily: 'IBMPlexMono')),
                Row(children: [
                  Center(child:
                    SizedBox(
                      height: widgetHeight,
                      width: widgetWidth,
                      child:
                      DropDownTextField(
                        listTextStyle: TextStyle(fontSize: 20),
                        padding: EdgeInsets.symmetric(vertical: 0.1),
                        dropDownList: cities,
                        enableSearch: true,
                        textFieldDecoration: InputDecoration(icon: const Icon(Icons.location_city),enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(20)),borderSide: BorderSide(color: citybordcolr))),//counterStyle: TextStyle()),
                        onChanged: (value) {
                        try{
                          if(value.name.runtimeType == String){
                            data[0]=value.name;
                            theatresFun(value.name);
                            movieFun(value.name);
                            cityChosen = true;
                          }
                        }
                        catch(e){data = ['','','',DateFormat('yyyy-MM-dd').format(DateTime.now())];cityChosen=false;setState(() {});
                        }
                        },
                      )
                    )
                  )
                ])
              ],)
            ,),
            SizedBox(height: spaceBetween,),
            SizedBox(
              height: boxHeight,
              width: MediaQuery.of(context).size.width,
              child:
                Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                const Text('② Choose a theatre:',style: TextStyle(wordSpacing: 5,fontWeight: FontWeight.bold,fontFamily: 'IBMPlexMono')),
                Row(children:[
                    Center(child:
                      SizedBox(
                        height: widgetHeight,
                        width: widgetWidth,
                        child:
                        DropDownTextField(
                          isEnabled: cityChosen,
                          listTextStyle: TextStyle(fontSize: 10),
                          dropDownList: theatres,
                          enableSearch: true,
                          textFieldDecoration: InputDecoration(icon: Icon(Icons.theaters_rounded),enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(20),),borderSide: BorderSide(color: theatbordcolr))),
                          onChanged: (value) {
                            try{data[1] = value.name;}
                            catch(e){data[1] = ''; }
                          },
                        )
                      )
                    ),
                    theatreLoad,
                ])
              ],)
            ),
            SizedBox(height: spaceBetween,),
            SizedBox(
              height: boxHeight,
              width: MediaQuery.of(context).size.width,
              child:
                Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                const Text('③ Select movie:',style: TextStyle(wordSpacing: 5,fontWeight: FontWeight.bold,fontFamily: 'IBMPlexMono')),
                Row(children:[
                    Center(child:
                      SizedBox(
                        height: widgetHeight,
                        width: widgetWidth,
                        child:
                        DropDownTextField(
                          isEnabled: cityChosen,
                          listTextStyle: TextStyle(fontSize: 10),
                          dropDownList: movies,
                          enableSearch: true,
                          textFieldDecoration: InputDecoration(icon: Icon(Icons.movie), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(20)),borderSide: BorderSide(color: movbordcolr))),
                          onChanged: (value) {
                            try{data[2] = value.name;}
                            catch(e){data[2]='';}
                          },
                        )
                      )
                    ),
                    movieLoad,
                ])
              ],)
            ),
            SizedBox(height: spaceBetween,),
            SizedBox(
              height: dateBoxHeight,
              width: MediaQuery.of(context).size.width,
              child:
                Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                const Text('④ Select date:',style: TextStyle(wordSpacing: 5,fontWeight: FontWeight.bold,fontFamily: 'IBMPlexMono')),
                //const Spacer(),
                Row(children: [
                const SizedBox(child: Icon(Icons.calendar_month)),
                const SizedBox(width: 7,),
                SizedBox(
                height: dateWidgetHeight,
                width: dateWidgetWidth,
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  minimumDate: DateTime.now(),
                  onDateTimeChanged: (DateTime newDateTime) {
                    data[3] = DateFormat('yyyy-MM-dd').format(newDateTime);
                  },
                ),
              ),
                ],)
              ],)
            ),
            SizedBox(height: spaceBetweenButton,),
            Center(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const  Color.fromARGB(255, 69, 67, 67),fixedSize: Size(buttonWidth , widgetHeight), shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10)))),child: const Text('Submit',style: TextStyle(color: Colors.white,wordSpacing: 5,fontWeight: FontWeight.bold,fontFamily: 'IBMPlexMono'),),
            onPressed: () 
            {
              var flag = false;
              citybordcolr = Colors.black;
              theatbordcolr = Colors.black;
              movbordcolr = Colors.black;
              for (var i = 0; i < 3; i++) {
                if (data[i] == ''){
                  flag = true;
                  if (i==0){
                      citybordcolr = Colors.red;
                  }
                  else if (i==1){
                      theatbordcolr = Colors.red;
                  }
                  else if (i==2){
                      movbordcolr = Colors.red;
                  }
                }
              }
              setState(() {
                
              });
              if (flag){
                topPadding = 0; 
                errorBox = Container(color: Colors.redAccent,width: MediaQuery.of(context).size.width,height: errboxheight,child: const Text('Please fill all the required details',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),));
                setState(() {
                  // sets error box for invalid input
                });
              }
              else{
                topPadding = top;
                errorBox = Container();
                setState(() {
                  // removes error box
                });
                AlertDialog notify = AlertDialog(
                insetPadding: EdgeInsets.fromLTRB(alertwidth, alertheight, alertwidth, alertheight),
                title: const Text('Success'),
                content: const Text('1 task added successfully...'),
                );
                Widget editButton = TextButton(onPressed: (){
                    Navigator.of(context, rootNavigator: true).pop('dialog');
                  }, child: const Text('Edit'));

                Widget okButton = TextButton(onPressed: ()async{
                  var insertedrow = await Database.insertData(data, theatreLink[data[1]]);
                  if (insertedrow.isNotEmpty){
                    Task.scheduleTask(insertedrow[0]);
                  }
                  Navigator.pop(context);
                  setState(() {
                    showDialog(
                    context: context,
                      builder: (BuildContext context) {
                        return notify;
                      }
                    // show completion status if data is stored
                );});
                  Timer(const Duration(milliseconds: 100),(){Navigator.of(context).pop(); AddTask.restartApp(context);});
                }, child: const Text('Ok'));

                alert = AlertDialog(
                insetPadding: EdgeInsets.fromLTRB(alertwidth, alertheight, alertwidth, alertheight),
                title: const Text('Confirmation'),
                content: Center(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    const Text('Are the following details right?',),
                    const Text(''),
                    Text('City: {}'.format(data[0]),),
                    Text('Theater: {}'.format(data[1])),
                    Text('Movie: {}'.format(data[2]),),
                    Text('Date: {}'.format(DateFormat.yMMMMd('en_US').format(DateTime.parse(data[3]))),),
                  ])),
                actions: [
                  editButton,
                  okButton,
                ],
                );
                setState(() {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return alert;
                  },
                );
                });
              }
            },
            )),
        ],
        ))
        ));
    }
    else{
    return const Center(child: CircularProgressIndicator(),);
    }
  }
}
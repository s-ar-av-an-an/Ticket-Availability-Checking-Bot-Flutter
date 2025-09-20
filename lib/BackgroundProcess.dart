import 'dart:async';
import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:ticketbot/Notifications.dart';
import 'package:ticketbot/webScrapper_Ticketnew.dart' as ws;
import 'package:ticketbot/Database.dart';
import 'package:url_launcher/url_launcher.dart';


class Task{
  static bool flag = true;
  static Notifications obj = Notifications();
  @pragma('vm:entry-point')
  static void bgTask(int uid, Map<String,dynamic> params) async {
    listenNotifications(obj);
    var data = params['data'];
    var id = params['id'];
    String theatre_link = data['link'];
    String date = data['date'];
    String movie = data['movie'];
    try{
      if (await ws.checkStatus(theatre_link,date ,movie)){
        obj.callNotification(
          title: 'Bookings Open',
          body: '${data['movie']} tickets open in ${data['theater']}, book soon...',
          payload: 'http://www.ticketnew.com$theatre_link?fromdate=$date',
        );
        //Database.removeOneRecord(data['ts']);
        print('..............Task Completed..............');
        //AndroidAlarmManager.cancel(id);
      }
    }
    catch(e){
      //no action
    }
  }

  static void scheduleTask(var data)async{
    var difference = DateTime.parse(data['date']).difference(DateTime.now()).inDays;
    await generateTask(data, difference);
  }

  static void reschedule() async{
    // runs once in every 24 hours
    // or when a task is added
    // generates child tasks for each entry
    var rows = await Database.getAllData();
    for (var x in rows){
      int difference = DateTime.parse(x['date']).difference(DateTime.now()).inDays;
      await generateTask(x, difference);
    }
  }
  static Future<bool> initialize() async{
    try{
      // Starts the Parent task
      await AndroidAlarmManager.oneShot(const Duration(seconds: 10), 10, reschedule);
      await AndroidAlarmManager.periodic(const Duration(hours: 24), 99, reschedule, rescheduleOnReboot: true);
      return true;
    }
    catch(e){
      return false;
    }
  }
  static generateTask(data,difference) async{
      var id = data['ts'].hashCode;
      obj.init();
      if (difference >= 30){
        await AndroidAlarmManager.periodic(const Duration(days: 5), id, bgTask, params:{'data':data,'id':id},rescheduleOnReboot: true);
      }
      else if (difference >= 20 && difference<= 30){
        await AndroidAlarmManager.periodic(const Duration(days: 1), id, bgTask, params:{'data':data,'id':id},rescheduleOnReboot: true);
      }
      else if (difference >= 10 && difference<= 20){
        await AndroidAlarmManager.periodic(const Duration(hours: 1), id, bgTask, params:{'data':data,'id':id},rescheduleOnReboot: true);
      }
      else if (difference >= 5 && difference<= 10){
        await AndroidAlarmManager.periodic(const Duration(minutes: 30), id, bgTask, params:{'data':data,'id':id},rescheduleOnReboot: true);
      }
      else{
        await AndroidAlarmManager.periodic(const Duration(seconds: 10), id, bgTask, params:{'data':data,'id':id},rescheduleOnReboot: true);
      }
  }
  static void onListen(String? event) async{
    print('.......listend......');
    final Uri url = Uri.parse(event!);
    if (await canLaunchUrl(url)) {
      await launchUrl(url,mode: LaunchMode.externalApplication);
    }
    else{
      throw Exception('Could not launch $url');
    }
  }
  static void listenNotifications(Notifications obj) {
    obj.onNotifications.listen(onListen);
  }
}

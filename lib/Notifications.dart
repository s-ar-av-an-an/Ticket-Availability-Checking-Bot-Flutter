import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rxdart/rxdart.dart';

class Notifications{
  final notifications = FlutterLocalNotificationsPlugin();
  BehaviorSubject<String?> onNotifications = BehaviorSubject<String?>();

  NotificationDetails notificationDetails = const NotificationDetails(
      android: AndroidNotificationDetails(
        'channel id',
        'channel name',
        icon: 'app_icon',
        importance: Importance.max,
        actions: [
          AndroidNotificationAction('accept', 'Book now'),
          AndroidNotificationAction('cancel', 'Cancel'),
        ]
      ),
    );

  void callNotification({
    int id = 0,
    required String title,
    required String body,
    required String payload,
  }) async {
      return notifications.show(id, title, body, notificationDetails,payload: payload);
  }
  Future init({bool initScheduled=false}) async{
    print('Init is called');
    const settings = InitializationSettings(android: AndroidInitializationSettings('app_icon'));

    bool? res = await notifications.initialize(
      settings,
      onDidReceiveNotificationResponse: onrecieve
    );
    res!?print('....Initialized...'):print('.....Not initialized.....');
  }
  void onrecieve(NotificationResponse details)async{
    onNotifications.add(details.payload);
    print('recieved');
  }
}

void notificationPermission() async {
  await Permission.notification.isDenied.then((value) {
    if (value) {
      Permission.notification.request();
    }
  });
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
}

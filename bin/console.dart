import 'package:console/cas_login.dart';
import 'package:console/net_login.dart';
import 'package:console/socket.dart';
import 'dart:io';

Future<void> main(List<String> arguments) async {
  
  if (arguments.isEmpty) {
    print('1.查看设备列表\n2.登录校园网\n3.logout');
    String? choice = stdin.readLineSync();
    switch (choice) {
      case '1':
        //formatDevice();
        await getDevices();
        break;
      case '2':
        final loginResult = await netLogin(1);
        print(loginResult);
        break;
      case '3':
        final sessionId = await getSessionId();
        final logoutResult = await selfLogout(sessionId);
        print('Result: $logoutResult');
        break;
      default:
    }
  } else if (arguments.first == 'devices') {
    await getDevices();
  }
}
Future<void> getDevices() async {
  final devicesList = await formatDevice();
    print('Do you want to kick out someone?(y/n)');
    String kickOrNot = (stdin.readLineSync() ?? '').toLowerCase();
    switch (kickOrNot) {
      case 'y':
        
        print('请输入序号: ');
        final num = stdin.readLineSync();
        if (num != null && num.isNotEmpty) {
          try {
            int i = int.parse(num);
            final deviceName = devicesList[i]['deviceName'];//String in Map which in List
            final kickResult = await kickOut(
              onlineDevices: devicesList,
              deviceName: deviceName,
            );
            print('Result: $kickResult');
          } catch (e) {
            print('illegal input\n $e');
          }
        } else {
          print('input is empty');
        }
        break;
      case 'n':
        if ((await captiveCheck()) == 0) {
          print('Do you want to login to net?');
          final ifLogin2Net = stdin.readLineSync();
          if (ifLogin2Net == 'y') {
            final loginResult = await netLogin(1);
            print(loginResult);
          }
        }
    }
}
Future<List> formatDevice() async {
  if (await selfLogin()) {
    // ignore: unused_local_variable
    int index = 0; //list counter
    final devicesList = await listDevices();
    print(devicesList);

    for (var item in devicesList) {
      print('$index: ${item['deviceName']} ${item['deviceType']}');
      print('${item['userMac']} | ${item['userIpv4']}');
      print('=' * 20);
      index++;
    }
    return devicesList;
  } else {
    throw 'CAS login failed';
  }
}

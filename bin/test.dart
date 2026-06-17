import 'package:console/cas_login.dart';
import 'dart:io';

void main(List<String> arguments) async{
  //print(arguments.first);
  print('请输入序号: ');
        final num = stdin.readLineSync();
        print(num.runtimeType);
        if (num != null && num.isNotEmpty) {
        
            int i = int.parse(num);
            print(i);
            print(i.runtimeType);
            var device = [{'onlineUserUuid': '444840f09d542446019e974568302066', 'deviceName': 'iqoo'}];
            final kickResult = await kickOut(
              onlineDevices: device,
              deviceName: 'iqoo',
            );
            print('Result: $kickResult');
        } else {
          print('empty');
        }
}

import 'dart:io';

void main() {
  String password = "";

  do {
    print("비밀번호를 입력하세요:");
    password = stdin.readLineSync()!;
  } while (password != "1234");
  print("비밀번호가 맞습니다!");
}


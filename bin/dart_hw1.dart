void main() {
  print("===Q1===");
  print(swapNumber(1));
  print(swapNumber(0));

  print("===Q2===");
  String str =
      "The quick brown fox jumps over three meter and better than a lazy dog";
  print("string:[ $str ], contains all letters? ${checkLetters(str)}");

  String str2 = "toosmallword";
  print("string:[ $str2 ], contains all letters? ${checkLetters(str2)}");

  print("===Q3===");
  countLetters("mississippi");
  countLetters("successful");
  countLetters("irresistibility");

  print("===Q extra===");
  countLettersList("mississippi");
  countLettersList("successful");
  countLettersList("irresistibility");
  countLettersList2("mississippi");
  countLettersList2("successful");
  countLettersList2("irresistibility");

}

int swapNumber(int number) {
  if (number == 0) {
    return 1;
  } else {
    return 0;
  }
}
// another way: int swapNumber(int number) => number == 0 ? 1 : 0;

bool checkLetters(String str) {
  str = str.toLowerCase();
  const letters = "abcdefghijklmnopqrstuyvwxyz";
  for (int i = 0; i < letters.length; i++) {
    if (str.contains(letters[i])) {
      continue;
    } else {
      return false;
    }
  }
  return true;
}

void countLetters(String str) {
  Map<String, int> map = {};

  for (int i = 0; i < str.length; i++) {
    if (map[str[i]] == null) {
      map[str[i]] = 0;
    }
    map[str[i]] = map[str[i]]! + 1;
  }

  print("input: $str, $map");
}

void countLettersList(String str) {
  List<int> list = [];
  // list of 26 zeros for counting 26 letters
  for (int i = 0; i < 26; i++) {
    list.add(0);
  }

  str = str.toLowerCase();
  for (int i = 0; i < str.length; i++) {
    int index = "abcdefghijklmnopqrstuyvwxyz".indexOf(str[i]);
    if (index != -1) {
      list[index]++;
    }
  }

  print("$str:");
  for (int i = 0; i < list.length; i++) {
    if (list[i] > 0) {
      print("${"abcdefghijklmnopqrstuyvwxyz"[i]} : ${list[i]}");
    }
  }
}

// another way
void countLettersList2(String str) {
  // list of 26 zeros for counting 26 letters
  List<int> list = List.filled(26, 0);

  str = str.toLowerCase();
  for (int i = 0; i < str.length; i++) {
    int charCode = str.codeUnitAt(i);

    if (charCode >= 97 && charCode <= 122) {
      list[str.codeUnitAt(0) - 97]++;
    }
  }

  print("$str:");
  for (int i = 0; i < list.length; i++) {
    if (list[i] > 0) {
      String char = String.fromCharCode(i + 97);
      print("$char: ${list[i]}");
    }
  }
}

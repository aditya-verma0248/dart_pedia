import 'dart:io'; // FIX: required for stdin / stdout / stderr

const version = '0.0.1';

void main(List<String> arguments) {
  if (arguments.isEmpty || arguments.first == 'help') {
    printUsage();
  } else if (arguments.first == 'version') {
    print('Dartpedia CLI version $version');
  } else if (arguments.first == 'search') {
    final inputArgs = arguments.length > 1 ? arguments.sublist(1) : null;
    searchWikipedia(inputArgs);
  } else {
    printUsage();
  }
}

void searchWikipedia(List<String>? arguments) {
  final String articleTitle;
  if (arguments == null || arguments.isEmpty) {
    // FIX: was 'stdin.readLineSync()??' (a string literal). Now reads real stdin.
    stdout.write('Please provide an article title: ');
    final String? input = stdin.readLineSync(); // String? — null on EOF
    if (input == null || input.trim().isEmpty) {
      stderr.writeln('No title entered. Nothing to search.');
      return;
    }
    articleTitle = input.trim();
  } else {
    final String joined = arguments.join(' ').trim();
    // FIX: reject empty/whitespace-only titles, e.g. `search ""`
    if (joined.isEmpty) {
      stderr.writeln('Article title cannot be empty.');
      return;
    }
    articleTitle = joined;
  }
  print('Looking up articles about "$articleTitle". Please wait.');
  print('Here ya go!');
  // FIX: typo "artice" -> "article" (still a stub until real search is built)
  print('(Pretend this is an article about "$articleTitle")');
}

void printUsage() {
  print(
    "The following commands are valid: 'help', 'version', 'search <ARTICLE-TITLE>'",
  );
}

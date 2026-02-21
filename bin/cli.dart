import 'package:command_runner/command_runner.dart';


const version = '0.0.1';


void main(List<String> arguments) {
  var commandRunner = CommandRunner(
    onOutput: (String output) async {
      await write(output);
    },
    onError: (Object error) {
      if (error is Error) {
        throw error;
      }
      if (error is Exception) {
        print(error);
      }
    },
  )..addCommand(HelpCommand());
  commandRunner.run(arguments);
}

// void main(List<String> arguments) {
//   // [Step 6 update] Add onError method
//   var commandRunner = CommandRunner(
//     onError: (Object error) {
//       if (error is Error) {
//         throw error;
//       }
//       if (error is Exception) {
//         print(error);
//       }
//     },
//   )..addCommand(HelpCommand());
//   commandRunner.run(arguments);
// }




// void main(List<String> arguments) async { // main is now async and awaits the runner
//   var runner = CommandRunner(); // Create an instance of your new CommandRunner
//   await runner.run(arguments); // Call its run method, awaiting its Future<void>
// }


// const version = '0.0.1';

// void main(List<String> arguments) {
//   if (arguments.isEmpty || arguments.first == 'help') {
//     printUsage();
//   } else if (arguments.first == 'version') {
//     print('Dartpedia CLI version $version');
//   } else if (arguments.first == 'wikipedia') {
//     final inputArgs = arguments.length > 1 ? arguments.sublist(1) : null;
//     searchWikipedia(inputArgs);
//   } else {
//     printUsage();
//   }
// }

// void searchWikipedia(List<String>? arguments) async { /* ... existing logic ... */ }
// void printUsage() { /* ... existing logic ... */ }
// Future<String> getWikipediaArticle(String articleTitle) async { /* ... existing logic ... */ }




// const version = '0.0.1'; 

// void main(List<String> arguments) {
//   if (arguments.isEmpty) {
//     print('Hello, Dart!');
//   } else if (arguments.first == 'version') {
//     print('Dartpedia CLI version $version');
//   }
// }

// void main(List<String> arguments) {
//   if (arguments.isEmpty || arguments.first == 'help') {
//     printUsage(); // Change this from 'Hello, Dart!'
//   } else if (arguments.first == 'version') {
//     print('Dartpedia CLI version $version');
//   } else {
//     printUsage(); // Catch-all for any unrecognized command.
//   }
// }

// void main(List<String> arguments) {
//   if (arguments.isEmpty || arguments.first == 'help') {
//     printUsage();
//   } else if (arguments.first == 'version') {
//     print('Dartpedia CLI version $version');
//   } else if (arguments.first == 'search') {
//     // Add this new block:
//     final inputArgs = arguments.length > 1 ? arguments.sublist(1) : null;
//     searchWikipedia(inputArgs);
//     print('Search command recognized!');
//   } else {
//     printUsage();
//   }
// }


// void main(List<String> arguments) {
//   if (arguments.isEmpty || arguments.first == 'ezz') {
//     printUsage();
//   } else if (arguments.first == 'version') {
//     print('Ezzpedia cli  $version');
//   } else if (arguments.first == 'wikipedia') {
//     final inputArgs = arguments.length > 1 ? arguments.sublist(1) : null;
//     searchWikipedia(inputArgs);
//     print('search command recognized');
//   } else {
//     printUsage();
//   }
// }


// void searchWikipedia(List<String>? arguments) { // Add this new function and add ? to arguments type
//   print('searchWikipedia received arguments: $arguments');
// }

// void searchWikipedia(List<String>? arguments) {
//   final String articleTitle;

//   // If the user didn't pass in arguments, request an article title.
//   if (arguments == null || arguments.isEmpty) {
//     print('Please provide an article title.');
//     // Await input and provide a default empty string if the input is null.
//     articleTitle = stdin.readLineSync() ?? '';
//   } else {
//     // Otherwise, join the arguments into a single string.
//     articleTitle = arguments.join(' ');
//   }

//   print('Current article title: $articleTitle');
// }



// void searchWikipedia(List<String>? arguments) async {
//   final String articleTitle;

//   // If the user didn't pass in arguments, request an article title.
//   if (arguments == null || arguments.isEmpty) {
//     print('Please provide an article title.');

//     final inputFromStdin = stdin.readLineSync(); // Read input
//     if (inputFromStdin == null || inputFromStdin.isEmpty) {
//       print('No article title provided. Exiting.');
//       return; // Exit the function if no valid input
//     }
//     // Await input and provide a default empty string if the input is null.
//     articleTitle = inputFromStdin;

//   } else {
//     // Otherwise, join the arguments into the CLI into a single string
//     articleTitle = arguments.join(' ');
//   }

//   print('Looking up articles about "$articleTitle". Please wait.');
//   var articleContent = await getWikipediaArticle(articleTitle);
//   print(articleContent); // Print the full article response (raw JSON for now)
// }

// Future<String> getWikipediaArticle(String articleTitle) async {
//   final url = Uri.https(
//     'en.wikipedia.org', // Wikipedia API domain
//     '/api/rest_v1/page/summary/$articleTitle', // API path for article summary
//   );

//   final response = await http.get(url);

//   if (response.statusCode == 200) {
//     return response.body;
//   }

//   return 'Error: Failed to fetch article "$articleTitle". Status code: ${response.statusCode}';

// }


// void printUsage() { // Add this new function
//   print(
//     "The following commands are valid: 'help', 'version', 'search <ARTICLE-TITLE>'"
//   );
// }

// 1
// dart bin/cli.dart version
// 2
// dart bin/cli.dart help
// 3
// dart bin/cli.dart search

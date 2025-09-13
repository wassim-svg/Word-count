class WordCount {
  Map<String, int> countWords(String input) {
    final counts = <String, int>{};

    final wordRegex = RegExp(r"\b[\w']+\b");

    for(final match in wordRegex.allMatches(input.toLowerCase())) {
      final word = match.group(0)!;


      if(word.replaceAll("'", "").isEmpty) continue;

      counts[word] = (counts[word] ?? 0) + 1;
    }

    return counts;
  }
}
# Ruby Pig Latin Translator

A Ruby program that converts words and sentences into Pig Latin.

## How It Works
- Identifies vowels, including `y` when it isn't the first letter.
- Moves leading consonants to the end of a word and adds `ay`.
- Adds `way` to words beginning with vowels.
- Keeps `qu` together when moving consonants.
- Preserves punctuation, hyphenated words, and capitalization.
- Provides built-in examples and accepts user input.

## Technologies
- Ruby
- Arrays and string manipulation
- Regular expressions
- Methods and iteration

## Example
```text
Queen square rhythm my yellow
→ Eenquay aresquay ythmrhay ymay ellowyay
```

## Special Cases
- Words without vowels receive `ay`.
- Hyphenated words are translated part by part.
- Trailing punctuation remains in place.

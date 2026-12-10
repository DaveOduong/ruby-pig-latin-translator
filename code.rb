VOWELS = %w[a e i o u A E I O U].freeze

def vowel?(letters, i)
  ch = letters[i]
  return true if VOWELS.include?(ch)

  # 'y' acts as a vowel unless it is the very first letter.
  ch.downcase == "y" && i > 0
end

def translate_part(part)
  # Separate letters from trailing punctuation (like !, ?, .).
  match = part.match(/^([A-Za-z]+)([^A-Za-z]*)$/)
  return part unless match

  word, punct = match[1], match[2]

  # Vowel at the start -> add "way".
  return "#{word}way#{punct}" if vowel?(word, 0)

  # Find where leading consonants end (keep "qu" together).
  idx = 0
  while idx < word.length
    if word[idx, 2].downcase == "qu"
      idx += 2
      break
    end
    break if vowel?(word, idx)
    idx += 1
  end

  # No vowels -> add "ay".
  return "#{word}ay#{punct}" if idx >= word.length

  front = word[0...idx]
  rest  = word[idx..]

  # Keep capitalization clean.
  if word[0] == word[0].upcase && word.length > 1
    rest  = rest.capitalize
    front = front.downcase
  end

  "#{rest}#{front}ay#{punct}"
end

def pig_latin(text)
  text.split.map do |token|
    token.split("-").map { |part| translate_part(part) }.join("-")
  end.join(" ")
end

# --- Numbered Examples ---
examples = [
  "Queen square rhythm my yellow",
  "Ice-cream apple string!",
  "Ruby is fun."
]

puts "=== Pig Latin Translator ==="
puts "Examples:"
examples.each_with_index do |line, i|
  puts "  #{i + 1}. #{line}  ->  #{pig_latin(line)}"
end

# --- Prompt for User Input ---
puts "\nNow try yours!"
print "Enter a word or sentence: "
input = gets&.chomp.to_s

if input.strip.empty?
  puts "No input entered."
else
  puts "Pig Latin: #{pig_latin(input)}"
end

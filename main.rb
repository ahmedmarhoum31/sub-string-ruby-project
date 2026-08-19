dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

def substrings(string,dictionary)
  words_list = Hash.new(0)
  string_words = string.split(" ")
  dictionary.each do |word|
    string_words.each do |string_word|
      if string_word.downcase.include?(word)
        words_list[word] +=1
      end
    end
  end
  words_list
end

puts substrings("Howdy partner, sit down! How's it going?", dictionary)

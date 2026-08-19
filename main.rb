dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

def substrings(string,dictionary)
  string  = string.downcase.split(" ")
  dictionary.each_with_object(Hash.new(0)) do |word, count|
    count[word] = string.count{|string_word| string_word.include?(word)}
    if count[word] == 0
      count.delete(word)
    end
  end
end

puts substrings("Howdy partner, sit down! How's it going?", dictionary)

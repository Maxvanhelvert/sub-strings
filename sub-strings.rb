# method takes a string and an array. 
# checks each item in the array against the word.
# if the word contains the item of the array, 
# add it to a hash with the item as the key and a count as the value.

def substrings(word, array)
  down_word = word.downcase
  array.reduce(Hash.new(0)) do |result, item|
    if down_word.include?(item) 
      result[item] += 1
    end
    result
  end
end

dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

print substrings("Howdy partner, sit down! How's it going?", dictionary)

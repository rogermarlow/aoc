#!/usr/bin/env ruby

# MOST FREQUENT IDS
#
# We parse the input, which looks like this:
#
# 57
# 55
# 76
# 57
#
# Read each line and treat as a hash key. Increment the value at that key.
# Once all read, sort by value in either ascending or descending order
# using Ruby's sort_by{|k,v| -v} idiom for descending.
# Then the largest is at the front or the smallest if we sort ascending.
# Extract the first 3 keys
# Print their product.
#
# ./answer.rb tiny.txt
# ./answer.rb input.txt

class Puzzle
  MOST        = -1
  LEAST       = -MOST
  FIRST_THREE = 0..2

  def initialize
    @ids = Hash.new(0)
    ARGF.each_line(chomp: true).each do |line|
      @ids[line.to_i] += 1
    end
  end

  def part1
    puts "part1: #{commoniser(MOST)}"
  end

  def part2
    puts "part2: #{commoniser(LEAST)}"
  end

  private

  def commoniser(most_or_least)
    @ids
      .sort_by { |_, v| most_or_least * v }
      .to_h
      .keys[FIRST_THREE]
      .inject(:*)
  end
end

p = Puzzle.new
p.part1
p.part2

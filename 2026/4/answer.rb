#!/usr/bin/env ruby

# Perilous Pier
#
# Make 2xn, 3xn, 4xn, ... matrices out of the input string
# The first one to not have any clashes in any column is the required length.
#
# rgbrgbrgbr
#
# rb
# br clash
# ::
#
# rgb
# rgb
# rgb
# r   No clashes, 3 is the answer
#
# ??bg?v??
#
# ??
# bg
# ?v clash
#
# ??b
# g?v clash
#
# ??bg
# ?v?? no clash, 4 is the answer
#
# o??v???y
#
# o?
# ?v
# ??
# ?y clash
#
# o??
# v?? clash
#
# o??v
# ???y clash
#
# o??v?
# ??y  5 is the answer

class Puzzle
  def initialize
    @barcodes = []
    ARGF.each_line(chomp: true).each do |row|
      @barcodes << row
    end
  end

  def part1
    instruction_lengths = @barcodes.map do |barcode|
      length_of_shortest_instruction(barcode)
    end
    puts "Part 1: #{instruction_lengths.sum}"
  end

  def part2
    puts "Part 2: #{length_of_shortest_instruction(@barcodes.join)}"
  end

  private

  def length_of_shortest_instruction(barcode)
    letters = barcode.chars

    (1..letters.size).each do |repeat_len|
      return repeat_len unless cols_have_clashes?(fold_by(barcode, repeat_len))
    end
  end

  def fold_by(string, len)
    string.scan(/.{1,#{len}}/)
  end

  # [ 'abc', 'abc', 'a?c', ... ]
  # which we think of as
  # 'abc'
  # 'abc'
  # 'a?c'
  #
  # Extract the columns and see if those cols have the same chars
  # ? is a wildcard matching any letter
  # Incomplete rows give ['a', 'b', nil]
  # Only need the uniq chars in a col.
  # No clashes if there is either 1 uniq char, or two with one or both '?'
  def cols_have_clashes?(substrings)
    size_of_sub_string = substrings.first.chars.size
    (0..(size_of_sub_string - 1)).each do |letter_index|
      column = substrings.map { |s| s[letter_index] }.uniq
      return true if col_clash?(column)
    end
    false
  end

  def col_clash?(column)
    case column.compact.count # remove nils, they are like wildcards
    when 1
      false # 1 type of char in col, so no clashes
    when 2
      if column.any? { |c| c == '?' }
        false # one or both are ?, so no clash
      else
        true # neither are ?, so both different chars, so clash
      end
    else
      true # 3 or more means clash
    end
  end
end

p = Puzzle.new
p.part1
p.part2

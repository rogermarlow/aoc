#!/usr/bin/env ruby

# PETRICHOR
#
# We read the input:
#  #...#
#  .....
#  .....
#  .....
#  #...#
#
# into a 2D array
#
# [["#", ".", ".", ".", "#"],
#  [".", ".", ".", ".", "."],
#  [".", ".", ".", ".", "."],
#  [".", ".", ".", ".", "."],
#  ["#", ".", ".", ".", "#"]]
#
# Then look for straight and rotated squares.
# A rotated square has 4 sides the same length, but that length includes a right angle.
#
class Puzzle
  def initialize
    @map = []
    ARGF.each_line(chomp: true).each do |row|
      @map << row.chars
    end
    @last_col = @map.first.count - 1
    @last_row = @map.count - 1
    @squares    = 0
  end

  def part1
    @map.each_with_index do |row, row_index|
      row.each_with_index do |plot, col_index|
        next if   row_index == @last_row \
               || col_index == @last_col \
               || plot == '.' # No tree

        # Tree here.
        # Check if trees at other 3 corners for side that fit in remaining space
        max_side = [@last_col - col_index, @last_row - row_index].min
        (1..max_side).each do |side|
          @squares += 1 if trees_at_three_corners?(row_index, col_index, side)
        end
      end
    end
    puts "Part 1: #{@squares}"
  end

  def part2
    straight = @squares # Remeber the output from part1
    reset
    # Search map from top, so first tree is a "top" corner
    @map.each_with_index do |row, row_index|
      row.each_with_index do |plot, col_index|
        next if row_index == @last_row \
             || col_index == @last_col \
             || plot == '.' # No tree

        # There is a tree here and it is a potential "top" corner.
        # The tree is at (col_index, row_index) where 0..col_index..(@last_col-1) and 0..row_index..(@last_row-1)
        # Look left and down for the next corner with horizontal and vertical step sizes h,v starting at 1 each
        (1..col_index).each do |h|
          (1..(@last_row - row_index)).each do |v|
            @squares += 1 if trees_at_three_rotated_corners?(row_index, col_index, h, v)
          end
        end
      end
    end
    puts "Part 2: #{straight + @squares}"
  end

  private

  def reset
    @squares = 0
  end

  def trees_at_three_corners?(row_idx, col_idx, side)
    @map[row_idx][col_idx + side] == '#' \
    && @map[row_idx + side][col_idx + side] == '#' \
    && @map[row_idx + side][col_idx] == '#'
  end

  # Check trees at  Left(h) + Down(v), Down(h) + Right(v),  Right(h) + Up(v), Up(h) + Left(v)
  #                 (C-h, R+v)       , (C-h+v, R+v+h)    ,  (C+v, R+h), (C, R) Back to start
  #
  def trees_at_three_rotated_corners?(row_idx, col_idx, h, v)
    return false if (row_idx + v + h > @last_row) || (col_idx - h + v > @last_col)

    @map[row_idx + v][col_idx - h] == '#' \
 && @map[row_idx + v + h][col_idx - h + v] == '#' \
 && @map[row_idx     + h][col_idx     + v] == '#' \
 && @map[row_idx][col_idx] == '#'
  end
end

p = Puzzle.new
p.part1
p.part2

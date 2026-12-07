#!/usr/bin/env ruby

# ROBOT
#
# We parse the input, which looks like this:
#
# vbgyor...
#
#
# ./answer.rb tiny.txt
# ./answer.rb input.txt

class Puzzle
  WAYPOINTS = 'roygbv'.chars
  AND_MOVE  = true
  DONT_MOVE = false

  def initialize
    @program = ARGF.read.chomp.chars
    @position = @distance_travelled = 0
  end

  def part1
    travelled = 0
    @program.each do |next_waypoint|
      travelled += steps_to_get_to(next_waypoint, AND_MOVE)
    end
    puts "Part 1: #{travelled}"
    # Reset for part 2
    @position = @distance_travelled = 0
  end

  def part2
    # Count the number of waypoint types in @program
    # {"g" => 217, "r" => 286, "o" => 168, "v" => 101, "b" => 245}
    @counts = Hash.new(0)
    @program.each_with_object(@counts) { |waypoint, counts| counts[waypoint] += 1 }

    travelled = 0
    while (waypoint = find_most_distant_waypoint)
      travelled += steps_to_get_to(waypoint, AND_MOVE)
    end

    puts "Part 2: #{travelled}"
  end

  private

  def find_most_distant_waypoint
    return nil unless still_some_waypoints

    wp = @counts.max_by { |waypoint, _| steps_to_get_to(waypoint, DONT_MOVE) }.first
    @counts[wp] -= 1
    @counts.delete(wp) if @counts[wp].zero?
    wp
  end

  def steps_to_get_to(next_waypoint, move)
    new_position = steps = 0
    loop do
      steps += 1
      new_position = (@position + steps) % 6
      break if WAYPOINTS[new_position] == next_waypoint
    end

    @position = new_position if move
    steps
  end

  def still_some_waypoints
    @counts.any? { |_key, value| value.positive? }
  end
end

p = Puzzle.new
p.part1
p.part2

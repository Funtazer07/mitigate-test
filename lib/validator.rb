class Validator
  def initialize(puzzle_string)
    @puzzle_string = puzzle_string
  end

  def self.validate(puzzle_string)
    new(puzzle_string).validate
  end

def validate
  # Parse the puzzle into a 9×9 grid. Return invalid if parsing failed.
  grid = parse_grid
  return "Sudoku is invalid." unless grid

  # Validate structural Sudoku rules.
  return "Sudoku is invalid." unless valid_rows?(grid)
  return "Sudoku is invalid." unless valid_columns?(grid)
  return "Sudoku is invalid." unless valid_boxes?(grid)

  # Determine if the board is unfinished/fully solved.
  incomplete?(grid) ? "Sudoku is valid but incomplete." : "Sudoku is valid."
end

private

# Extract all digits from the input and build a 9×9 integer grid.
# Return nil if the puzzle does not contain exactly 81 cells.
def parse_grid
  digits = @puzzle_string.scan(/\d/).map(&:to_i)
  return nil unless digits.size == 81
  digits.each_slice(9).to_a
end

# A group is valid if all non-zero numbers appear once.
def valid_group?(nums)
  values = nums.reject { |n| n == 0 }
  values.uniq.size == values.size
end

# Validate all rows.
def valid_rows?(grid)
  grid.all? { |row| valid_group?(row) }
end

# Validate al columns.
def valid_columns?(grid)
  (0...9).all? do |col|
    column = (0...9).map { |row| grid[row][col] }
    valid_group?(column)
  end
end

# Validate all 3×3.
def valid_boxes?(grid)
  [0, 3, 6].all? do |row_start|
    [0, 3, 6].all? do |col_start|
      box = []
      (row_start...(row_start + 3)).each do |r|
        (col_start...(col_start + 3)).each do |c|
          box << grid[r][c]
        end
      end
      valid_group?(box)
    end
  end
end

# A puzzle is incomplete if any zero cell exists.
def incomplete?(grid)
  grid.flatten.include?(0)
end
end

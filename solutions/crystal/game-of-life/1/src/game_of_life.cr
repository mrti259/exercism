module GameOfLife
  def self.tick(board : Array(Array(Int32))) : Array(Array(Int32))
    board.map_with_index do |row, x|
      top = x == 0 ? x : x-1
      bottom = x == board.size - 1 ? x : x+1
      row.map_with_index do |cell, y|
        left = y == 0 ? 0 : y-1
        right = y == row.size - 1 ? y : y+1

        alives = 0
        top.upto bottom do |i|
          left.upto right do |j|
            next if i == x && j == y
            alives += board[i][j]
          end
        end

        if cell == 1 && (2..3).includes? alives
          1
        elsif cell == 0 && alives == 3
          1
        else
          0
        end
      end
    end
  end
end

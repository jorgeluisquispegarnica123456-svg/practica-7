defmodule Solution do
  def main do
    n = IO.read(:line) |> String.trim() |> String.to_integer()
    towns =
      for _ <- 1..n do
        IO.read(:line)
        |> String.trim()
        |> String.split()
        |> Enum.map(&String.to_integer/1)
        |> List.to_tuple()
      end
    distance = fn {x1, y1}, {x2, y2} ->
      :math.sqrt((x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2))
    end
    indices = Enum.to_list(0..(n - 1))

    permutations = permutations(indices)
    total =
      permutations
      |> Enum.map(fn perm ->
        perm
        |> Enum.chunk_every(2, 1, :discard)
        |> Enum.reduce(0.0, fn [i, j], acc ->
          acc + distance.(Enum.at(towns, i), Enum.at(towns, j))
        end)
      end)
      |> Enum.sum()
    avg = total / length(permutations)

    :io.format("~.10f~n", [avg])
  end
  def permutations([]), do: [[]]

  def permutations(list) do
    for x <- list,
        rest <- permutations(list -- [x]),
        do: [x | rest]
  end
end

Solution.main()

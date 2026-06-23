defmodule Solution do
  import Bitwise

  def main do
    [n, m, x] = read_ints()

    books = for _ <- 1..n do
      [c | skills] = read_ints()
      {c, skills}
    end
    result =
      Enum.reduce(0..(1 <<< n) - 1, :inf, fn mask, best ->
        selected = Enum.filter(books |> Enum.with_index(), fn {_, i} ->
          (mask &&& (1 <<< i)) != 0
        end) |> Enum.map(&elem(&1, 0))

        cost = selected |> Enum.map(&elem(&1, 0)) |> Enum.sum()

        ok? = Enum.all?(0..m-1, fn j ->
          selected |> Enum.map(fn {_, s} -> Enum.at(s, j) end) |> Enum.sum() >= x
        end)

        if ok?, do: min(best, cost), else: best
      end)

    IO.puts(if result == :inf, do: -1, else: result)
  end

  defp read_ints do
    IO.read(:line) |> String.trim() |> String.split() |> Enum.map(&String.to_integer/1)
  end
end

Solution.main()

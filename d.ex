defmodule Solution do
  def main do
    k = IO.read(:line) |> String.trim() |> String.to_integer()
    IO.puts(bfs(Enum.to_list(1..9), k))
  end

  defp bfs([h | _], 1), do: h
  defp bfs([h | t], k) do
    d = rem(h, 10)
    next = [d-1, d+1] |> Enum.filter(&(&1 in 0..9)) |> Enum.map(&(h*10 + &1))
    bfs(t ++ next, k-1)
  end
end

Solution.main()

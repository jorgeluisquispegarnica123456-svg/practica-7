defmodule Solution do
  def main do
    [_n, q] = ri()
    s = IO.read(:line) |> String.trim() |> String.graphemes()

    pre = build(s)

    for _ <- 1..q do
      [l, r] = ri()
      IO.puts(Enum.at(pre, r-1) - Enum.at(pre, l-1))
    end
  end

  defp build(s) do
    Enum.zip(s, tl(s))
    |> Enum.map(fn {a,b} -> if a=="A" and b=="C", do: 1, else: 0 end)
    |> Enum.scan(0, &+/2)
    |> then(&([0] ++ &1))
  end

  defp ri, do: IO.read(:line) |> String.trim() |> String.split() |> Enum.map(&String.to_integer/1)
end

Solution.main()

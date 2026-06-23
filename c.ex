efmodule Solution do
  @mod 1_000_000_007
  @target ~c"chokudai"

  def main do
    s = IO.read(:line) |> String.trim() |> String.to_charlist()

    # dp[i] = número de formas de haber completado i caracteres de "chokudai"
    result =
      Enum.reduce(s, List.duplicate(0, 9) |> List.replace_at(0, 1), fn ch, dp ->
        # Buscar si ch coincide con algún carácter del target
        Enum.reduce(0..7, dp, fn i, acc ->
          if ch == Enum.at(@target, i) do
            nuevas = (Enum.at(acc, i + 1) + Enum.at(acc, i)) |> rem(@mod)
            List.replace_at(acc, i + 1, nuevas)
          else
            acc
          end
        end)
      end)

    IO.puts(Enum.at(result, 8))
  end
end

Solution.main()

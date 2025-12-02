defmodule AdventOfCode.Solutions.Y25.Day01 do
  alias AoC.Input

  # Transforma o entrada em uma lista de deltas.
  # ["L10", "R20"] -> [-10, 20]
  def parse(input, _part) do
    Input.read!(input)
    |> String.split("\n", trim: true)
    |> Enum.map(&parse_value/1)
  end

  # Movimento anti-horário
  defp parse_value(<<"L", value::binary>>) do
    -String.to_integer(value)
  end

  # Movimento horário
  defp parse_value(<<"R", value::binary>>) do
    String.to_integer(value)
  end

  def part_one(problem) do
    problem
    |> Enum.reduce({0, 50}, fn rot, {count, pos} ->
      # Calcula a nova posição bruta
      res = rem(rot + pos, 100)

      cond do
        # Se for negativo, tem que fazer a aritmética modular circular
        res < 0 -> {count, 100 + res}
        # Parou no 0, então incrementa o contador
        res == 0 -> {count + 1, 0}
        # Caso base, só atualiza a posição
        true -> {count, res}
      end
    end)
    # Retorna somente a quantidade de rotações
    |> elem(0)
  end

  def part_two(problem) do
    problem
    |> Enum.reduce({0, 50}, fn rot, {count, pos} ->
      # Calcula a nova posição com intervalo [0, 99]
      res =
        case rem(rot + pos, 100) do
          # Aritmética modular circular
          x when x < 0 -> 100 + x
          x -> x
        end

      turns =
        cond do
          # Se a posição for no 0, a quantidade de rotações é a divisão inteira
          pos == 0 -> div(rot, 100)
          # Movimento horário
          rot > 0 -> div(rot + pos, 100)
          # Movimento anti-horário
          true -> div(rot - 100 + pos, 100)
        end

      {count + abs(turns), res}
    end)
    # Retorna apenas a quantidade de rotações
    |> elem(0)
  end
end

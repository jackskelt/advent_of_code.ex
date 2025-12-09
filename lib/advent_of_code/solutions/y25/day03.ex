defmodule AdventOfCode.Solutions.Y25.Day03 do
  alias AoC.Input

  # "12345\n9876" -> [[1,2,3,4,5], [9,8,7,6]]
  def parse(input, _part) do
    Input.read!(input)
    |> String.split("\n", trim: true)
    |> Enum.map(fn v ->
      String.graphemes(v)
      |> Enum.map(&String.to_integer/1)
    end)
  end

  def part_one(problem) do
    problem
    |> Enum.map(fn v ->
      Enum.reduce(v, {0, 0}, fn next, {elem0, elem1} ->
        cond do
          elem1 > elem0 -> {elem1, next}
          next > elem1 -> {elem0, next}
          true -> {elem0, elem1}
        end
      end)
    end)
    |> Enum.sum_by(fn {a, b} ->
      a * 10 + b
    end)
  end

  def part_two(problem) do
    problem
    |> Enum.map(&reduce_value/1)
    |> Enum.sum()
  end

  def reduce_value(v) do
    target_len = 12
    # Quantos numeros podemos remover para sobrar exatamente 12
    drops_allowed = length(v) - target_len

    {stack, _} =
      Enum.reduce(v, {[], drops_allowed}, fn next, {seq, drops} ->
        insert_stack(seq, drops, next)
      end)

    Enum.reverse(stack)
    |> Enum.take(target_len)
    |> Enum.reduce(0, fn val, acc -> acc * 10 + val end)
  end

  # Função para limpar a pilha
  def insert_stack([], drops, val), do: {[val], drops}

  def insert_stack([head | tail] = stack, drops, val) do
    # Se ainda podemos remover e o atual é maior que o topo
    if drops > 0 and val > head do
      insert_stack(tail, drops - 1, val)
    else
      {[val | stack], drops}
    end
  end
end

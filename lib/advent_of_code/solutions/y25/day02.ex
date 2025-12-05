defmodule AdventOfCode.Solutions.Y25.Day02 do
  alias AoC.Input

  # Faz o parse da entrada transformando intervalos em tuplas de inteiros.
  # "10-12,15-20" -> [{10, 12}, {15, 20}]
  def parse(input, _part) do
    Input.read!(input)
    |> String.replace_suffix("\n", "")
    |> String.split(",", trim: true)
    |> Enum.map(fn str ->
      String.split(str, "-")
      |> Enum.map(&String.to_integer/1)
      |> List.to_tuple()
    end)
  end

  def part_one(problem) do
    problem
    |> Enum.reduce(0, fn val, acc ->
      acc +
        Enum.reduce(elem(val, 0)..elem(val, 1), 0, fn val, acc ->
          str = Integer.to_string(val)
          len = String.length(str)

          cond do
            # Se o tamanho for ímpar, é impossível dividir em duas metades iguais
            rem(len, 2) != 0 ->
              acc

            # Divide a string no meio e verifica se a primeira metade é equivalente à segunda
            String.split_at(str, div(len, 2))
            |> then(fn {a, b} -> String.equivalent?(a, b) end) ->
              acc + val

            true ->
              acc
          end
        end)
    end)
  end

  def part_two(problem) do
    problem
    |> Enum.reduce(0, fn val, acc ->
      acc +
        Enum.reduce(elem(val, 0)..elem(val, 1), 0, fn val, acc ->
          str = Integer.to_string(val)

          # Verifica se a string é formada pela repetição de qualquer substring usando KMP
          if substring_exists?(str) do
            acc + val
          else
            acc
          end
        end)
    end)
  end

  # KMP
  # Verifica padrão de repetição usando a tabela LPS (Longest Prefix Suffix)
  def substring_exists?(str) do
    list = create_prefix_table(str, List.duplicate(0, String.length(str)), 0, 1)
    str_len = String.length(str)
    last = List.last(list)

    # Se o último valor da LPS > 0 e o tamanho restante divide o total,
    # significa que existe um padrão que se repete.
    last != 0 and rem(str_len, str_len - last) == 0
  end

  # Constrói a tabela de prefixos (LPS array) recursivamente
  def create_prefix_table(str, lps, i, j) do
    cond do
      # Fim da string, retorna a tabela preenchida
      j == String.length(str) ->
        lps

      # Caracteres iguais => incrementa o tamanho do prefixo comum (i + 1) na posição j
      String.at(str, i) == String.at(str, j) ->
        create_prefix_table(str, List.replace_at(lps, j, i + 1), i + 1, j + 1)

      # Mismatch no início => avança apenas o j
      i == 0 ->
        create_prefix_table(str, lps, i, j + 1)

      # Mismatch no meio => retrocede o i para o valor anterior na tabela
      true ->
        create_prefix_table(str, lps, Enum.at(lps, i - 1), j)
    end
  end
end

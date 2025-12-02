# Advent of Code - Elixir

This repository contains my solutions for the [Advent of Code](https://adventofcode.com/) challenges, implemented in **Elixir**.

The project structure and tooling are powered by the [aoc](https://hex.pm/packages/aoc) package, which handles input fetching, file generation, and execution logic.

<img src="https://img.shields.io/badge/2%20%E2%AD%90-blue?style=for-the-badge&label=2025" alt="2 ⭐">

## 📂 Project Structure

Because this project uses the `aoc` helper, the file organization is standardized:

### 1. Solutions (`/lib/advent_of_code/solutions`)

The actual logic for each day resides here.

* **Location:** `lib/advent_of_code/yYY/dayXX.ex`
* **Structure:** Each file usually contains a `part1/1` and `part2/1` function where you write your solution code.

### 2. Tests (`/test`)

This is where example cases provided in the puzzle description are validated.

* **Location:** `test/YYYY/advent_of_code/dayXX_test.exs`
* **How to modify:** Open the corresponding test file to add the example inputs provided by the puzzle description.

    ```elixir
    # Example inside test/advent_of_code/2025/day_01_test.exs
    test "part one example" do
      input = ~S"""
      L68
      L30
      R48
      L5
      R60
      L55
      L1
      L99
      R14
      L82
      """

      assert 3 == solve(input, :part_one)
    end

      @part_one_solution 1145

    test "part one solution" do
      assert {:ok, @part_one_solution} == AoC.run(2025, 1, :part_one)
    end

    ```

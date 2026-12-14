defmodule Exol do
  @moduledoc """
  Exol is a smol Elixir axolotl.
  """

  @minute 60 * 1000
  @food [:bug, :worm, :error, :pellet]
  @hi ~w[*peep* *chirp* *squish* *squeak*]
  @yes ~w[*gulp* *slurp* *shloop* *pop*]
  @no ~w[*mlem* *blep* *blub* *poot*]

  def spawn do
    unless Process.whereis(__MODULE__) do
      spawn(fn -> live(0) end) |> Process.register(__MODULE__)

      IO.puts(Enum.random(@hi))
    end
  end

  def feed(food \\ :bug) do
    if pid = Process.whereis(__MODULE__), do: send(pid, {:food, food})
  end

  def release do
    if pid = Process.whereis(__MODULE__), do: send(pid, :release)
  end

  defp live(hunger) do
    receive do
      {:food, food} when food in @food -> eat(food)
      {:food, _} -> spit(hunger)
      :release -> :ok
    after
      @minute -> idle(min(hunger + 1, 100))
    end
  end

  defp eat(_food) do
    IO.puts(Enum.random(@yes))
    IO.puts("Hunger: 0")
    live(0)
  end

  defp spit(hunger) do
    IO.puts(Enum.random(@no))
    IO.puts("Hunger: #{hunger}")
    live(hunger)
  end

  defp idle(hunger) do
    IO.puts(Enum.random(@hi))
    IO.puts("Hunger: #{hunger}")
    live(hunger)
  end
end

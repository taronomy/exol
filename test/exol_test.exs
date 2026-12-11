defmodule ExolTest do
  use ExUnit.Case
  doctest Exol

  test "greets the world" do
    assert Exol.hello() == :world
  end
end

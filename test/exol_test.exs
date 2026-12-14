defmodule ExolTest do
  use ExUnit.Case
  doctest Exol

  test "greets the world" do
    assert Exol.hello() == :world
  end

  describe "%Exol{}" do
    test "has morph"
    test "has status"
    test "has hunger"
  end

  describe "Exol.spawn/1" do
    test "spawns an Exol by default" do
      assert :ok = Exol.spawn()
    end

    test "spawns N Exol"
    test "status changes"
    test "hunger increases"
  end

  describe "Exol.feed/1" do
    test "feeds :bug to every Exol by default"
    test "feeds an Exol with PID"
    test "feeds :error for 0 hunger"
  end

  describe "Exol.look/1" do
    test "looks every Exol by default"
    test "looks an Exol with PID"
  end

  describe "Exol.release/1" do
    test "releases every Exol by default"
    test "releases an Exol with PID"
  end
end

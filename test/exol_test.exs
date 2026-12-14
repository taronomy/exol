defmodule ExolTest do
  use ExUnit.Case

  test "lives" do
    assert :ok = Exol.spawn()

    on_exit(&Exol.release/0)
  end
end

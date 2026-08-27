defmodule Tidewave.ApplicationTest do
  use ExUnit.Case, async: false

  setup do
    previous = Application.get_env(:tidewave, :start_without_mix)

    on_exit(fn ->
      if is_nil(previous) do
        Application.delete_env(:tidewave, :start_without_mix)
      else
        Application.put_env(:tidewave, :start_without_mix, previous)
      end
    end)
  end

  test "starts MCP without Mix when explicitly configured" do
    Application.put_env(:tidewave, :start_without_mix, true)

    assert Tidewave.Application.children(false) == [Tidewave.MCP]
  end

  test "does not start MCP without Mix by default" do
    Application.delete_env(:tidewave, :start_without_mix)

    assert Tidewave.Application.children(false) == []
  end
end

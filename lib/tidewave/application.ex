defmodule Tidewave.Application do
  @moduledoc false
  use Application
  require Logger

  @impl true
  def start(_type, _args) do
    children = children()

    if children == [] do
      Logger.warning("application :tidewave is not starting because Mix is not running")
    end

    opts = [strategy: :one_for_one, name: Tidewave.Supervisor]
    Supervisor.start_link(children, opts)
  end

  @doc false
  def children(mix_running? \\ not is_nil(Application.spec(:mix, :vsn))) do
    if mix_running? or Application.get_env(:tidewave, :start_without_mix, false) do
      [Tidewave.MCP]
    else
      []
    end
  end
end

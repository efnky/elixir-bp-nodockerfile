defmodule ElixirBpNodockerfile.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    port = String.to_integer(System.get_env("PORT") || "4000")

    children = [
      {Plug.Cowboy,
       scheme: :http, plug: ElixirBpNodockerfile.Router, options: [port: port, ip: {0, 0, 0, 0}]}
    ]

    require Logger
    Logger.info("elixir-bp-nodockerfile listening on 0.0.0.0:#{port}")

    opts = [strategy: :one_for_one, name: ElixirBpNodockerfile.Supervisor]
    Supervisor.start_link(children, opts)
  end
end

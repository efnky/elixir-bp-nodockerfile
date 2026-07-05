defmodule ElixirBpNodockerfile.Router do
  use Plug.Router

  plug(:match)
  plug(:dispatch)

  get "/" do
    send_resp(conn, 200, "elixir-bp-nodockerfile (Dockerfile YOK, buildpack/öneri testi)")
  end

  match _ do
    send_resp(conn, 404, "not found")
  end
end

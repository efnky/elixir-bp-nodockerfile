FROM hexpm/elixir:1.18.1-erlang-27.2.1-alpine-3.21.2 AS builder

WORKDIR /app

ENV MIX_ENV=prod

RUN mix local.hex --force && \
    mix local.rebar --force

COPY mix.exs mix.lock ./
RUN mix deps.get --only prod
RUN mix deps.compile

COPY . .
RUN mix compile
RUN mix release

FROM alpine:3.21

RUN apk add --no-cache libstdc++ openssl ncurses-libs

WORKDIR /app

RUN addgroup -g 1001 -S appuser && \
    adduser -u 1001 -S appuser -G appuser

COPY --from=builder /app/_build/prod/rel/elixir_bp_nodockerfile ./

EXPOSE 8080

USER 1001

CMD ["bin/elixir_bp_nodockerfile", "start"]
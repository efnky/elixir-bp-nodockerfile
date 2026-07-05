# elixir-bp-nodockerfile 🔴

Bölüm 3 — Build yolu. **Saf mix (Dockerfile YOK).**

`mix.exs` var, **Dockerfile YOK**. Fihrist: buildpack uyumu Low (Paketo'da Elixir yok) →
komuta net bir **Dockerfile önerisi** vermeli. Beklenen 🔴: öneri geliyor mu, yoksa Bölüm 1'de
görüldüğü gibi sessizce AI-Dockerfile üretip tag/Hex-TLS gap'ine mi düşüyor — doğrula.

- Dil/Framework: Elixir 1.20 / Plug+Cowboy
- Bağımlılık: plug_cowboy
- Mimari: Monolit
- Build path: Dockerfile yok (buildpack Low → Dockerfile önerisi beklenir)
- Port: 4000
- Dockerfile: yok

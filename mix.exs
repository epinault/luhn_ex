defmodule Luhn.MixProject do
  use Mix.Project

  @version "0.4.0"
  @source_url "https://github.com/epinault/luhn_ex"

  def project do
    [
      app: :luhn,
      version: @version,
      elixir: "~> 1.13",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      aliases: aliases(),
      hex: hex(),
      description: "Luhn algorithm in Elixir",
      package: package(),
      docs: docs(),
      test_coverage: [threshold: 80],
      dialyzer: [
        plt_add_apps: [:ex_unit]
      ]
    ]
  end

  def application do
    [
      extra_applications: [:logger]
    ]
  end

  def cli do
    [preferred_envs: [precommit: :test]]
  end

  # Supply-chain hardening: Hex >= 2.6.0 ignores releases published less than
  # 7 days ago when resolving deps. Bypass for urgent fixes:
  # `HEX_COOLDOWN=0d mix deps.update <pkg>`.
  defp hex do
    [cooldown: "7d"]
  end

  # `mix precommit` runs the same checks as CI.
  # `mix audit` runs the dependency security audits CI runs (mix_audit + Hex).
  defp aliases do
    [
      audit: ["deps.audit", "hex.audit"],
      precommit: [
        "deps.unlock --check-unused",
        "compile --warnings-as-errors",
        "format --check-formatted",
        "credo --strict",
        "test --warnings-as-errors --cover"
      ]
    ]
  end

  defp deps do
    [
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:mix_audit, "~> 2.1", only: [:dev, :test], runtime: false},
      {:dialyxir, "~> 1.4", only: [:dev, :test], runtime: false},
      {:ex_doc, "~> 0.34", only: :dev, runtime: false},
      {:benchee, "~> 1.3", only: :dev, runtime: false}
    ]
  end

  defp package do
    [
      maintainers: ["Emmanuel Pinault"],
      licenses: ["MIT"],
      links: %{
        "GitHub" => @source_url,
        "Changelog" => "#{@source_url}/blob/master/CHANGELOG.md"
      }
    ]
  end

  defp docs do
    [
      main: "Luhn",
      source_ref: "v#{@version}",
      source_url: @source_url,
      extras: ["CHANGELOG.md", "CONTRIBUTING.md"]
    ]
  end
end

defmodule Sashite.Hand.MixProject do
  use Mix.Project

  @version "1.0.0"
  @source_url "https://github.com/sashite/hand.ex"

  def project do
    [
      app: :sashite_hand,
      version: @version,
      elixir: "~> 1.14",
      start_permanent: Mix.env() == :prod,
      description: description(),
      package: package(),
      deps: deps(),
      name: "Sashite.Hand",
      source_url: @source_url,
      homepage_url: "https://sashite.dev/specs/hand/",
      docs: [
        main: "readme",
        extras: ["README.md", "LICENSE"]
      ]
    ]
  end

  def application do
    [
      extra_applications: [:logger]
    ]
  end

  defp deps do
    [
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:dialyxir, "~> 1.4", only: [:dev, :test], runtime: false},
      {:ex_doc, "~> 0.31", only: :dev, runtime: false}
    ]
  end

  defp description do
    """
    HAND (Hold And Notation Designator) implementation for Elixir.
    Provides a standardized notation for off-board reserve locations in board games.
    """
  end

  defp package do
    [
      name: "sashite_hand",
      files: ~w(lib .formatter.exs mix.exs README.md LICENSE),
      licenses: ["Apache-2.0"],
      links: %{
        "GitHub" => @source_url,
        "Specification" => "https://sashite.dev/specs/hand/1.0.0/",
        "Documentation" => "https://hexdocs.pm/sashite_hand"
      },
      maintainers: ["Cyril Kato"]
    ]
  end
end

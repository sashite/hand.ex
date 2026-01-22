defmodule Sashite.Hand do
  @moduledoc """
  HAND (Hold And Notation Designator) implementation for Elixir.

  Provides parsing and validation of HAND notation for off-board
  reserve locations in board games.

  ## Examples

      iex> Sashite.Hand.parse("*")
      {:ok, :"*"}

      iex> Sashite.Hand.valid?("*")
      true

      iex> Sashite.Hand.valid?("e4")
      false

  See the [HAND Specification](https://sashite.dev/specs/hand/1.0.0/) for details.
  """

  @notation :*

  @doc """
  Returns the HAND notation atom representing an off-board reserve location.

  ## Examples

      iex> Sashite.Hand.notation()
      :"*"

      iex> Atom.to_string(Sashite.Hand.notation())
      "*"
  """
  @spec notation() :: atom()
  def notation, do: @notation

  @doc """
  Parses a HAND string into an atom.

  Returns `{:ok, :"*"}` if the input is valid, or `{:error, :invalid_hand_notation}` otherwise.

  ## Examples

      iex> Sashite.Hand.parse("*")
      {:ok, :"*"}

      iex> Sashite.Hand.parse("e4")
      {:error, :invalid_hand_notation}

      iex> Sashite.Hand.parse("")
      {:error, :invalid_hand_notation}
  """
  @spec parse(String.t()) :: {:ok, atom()} | {:error, :invalid_hand_notation}
  def parse("*"), do: {:ok, @notation}
  def parse(_), do: {:error, :invalid_hand_notation}

  @doc """
  Parses a HAND string into an atom, raising on error.

  Returns the `:"*"` atom if the input is valid, or raises `ArgumentError` otherwise.

  ## Examples

      iex> Sashite.Hand.parse!("*")
      :"*"

      iex> Sashite.Hand.parse!("e4")
      ** (ArgumentError) invalid hand notation
  """
  @spec parse!(String.t()) :: atom()
  def parse!(input) do
    case parse(input) do
      {:ok, notation} -> notation
      {:error, :invalid_hand_notation} -> raise ArgumentError, "invalid hand notation"
    end
  end

  @doc """
  Reports whether the input is a valid HAND notation.

  Returns `true` if the input is exactly the string `"*"`, `false` otherwise.

  ## Examples

      iex> Sashite.Hand.valid?("*")
      true

      iex> Sashite.Hand.valid?("e4")
      false

      iex> Sashite.Hand.valid?("")
      false

      iex> Sashite.Hand.valid?(nil)
      false
  """
  @spec valid?(term()) :: boolean()
  def valid?("*"), do: true
  def valid?(_), do: false
end

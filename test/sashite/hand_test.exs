defmodule Sashite.HandTest do
  use ExUnit.Case, async: true
  doctest Sashite.Hand

  # ============================================================================
  # notation/0
  # ============================================================================

  describe "notation/0" do
    test "returns :\"*\" atom" do
      assert Sashite.Hand.notation() == :*
    end

    test "returns an atom" do
      assert is_atom(Sashite.Hand.notation())
    end

    test "converts to \"*\" string" do
      assert Atom.to_string(Sashite.Hand.notation()) == "*"
    end
  end

  # ============================================================================
  # parse/1
  # ============================================================================

  describe "parse/1" do
    test "parses asterisk string to ok tuple" do
      assert Sashite.Hand.parse("*") == {:ok, :*}
    end

    test "returns {:error, :invalid_hand_notation} for empty string" do
      assert Sashite.Hand.parse("") == {:error, :invalid_hand_notation}
    end

    test "returns {:error, :invalid_hand_notation} for \"**\"" do
      assert Sashite.Hand.parse("**") == {:error, :invalid_hand_notation}
    end

    test "returns {:error, :invalid_hand_notation} for CELL coordinate" do
      assert Sashite.Hand.parse("e4") == {:error, :invalid_hand_notation}
    end

    test "returns {:error, :invalid_hand_notation} for whitespace-padded" do
      assert Sashite.Hand.parse(" * ") == {:error, :invalid_hand_notation}
    end

    test "returns {:error, :invalid_hand_notation} for leading whitespace" do
      assert Sashite.Hand.parse(" *") == {:error, :invalid_hand_notation}
    end

    test "returns {:error, :invalid_hand_notation} for trailing whitespace" do
      assert Sashite.Hand.parse("* ") == {:error, :invalid_hand_notation}
    end

    test "returns {:error, :invalid_hand_notation} for newline" do
      assert Sashite.Hand.parse("*\n") == {:error, :invalid_hand_notation}
    end

    test "returns {:error, :invalid_hand_notation} for random string" do
      assert Sashite.Hand.parse("hand") == {:error, :invalid_hand_notation}
    end
  end

  # ============================================================================
  # parse!/1
  # ============================================================================

  describe "parse!/1" do
    test "parses asterisk string to atom" do
      assert Sashite.Hand.parse!("*") == :*
    end

    test "returns notation/0 value" do
      assert Sashite.Hand.parse!("*") == Sashite.Hand.notation()
    end

    test "raises ArgumentError for empty string" do
      assert_raise ArgumentError, "invalid hand notation", fn ->
        Sashite.Hand.parse!("")
      end
    end

    test "raises ArgumentError for \"**\"" do
      assert_raise ArgumentError, "invalid hand notation", fn ->
        Sashite.Hand.parse!("**")
      end
    end

    test "raises ArgumentError for CELL coordinate" do
      assert_raise ArgumentError, "invalid hand notation", fn ->
        Sashite.Hand.parse!("e4")
      end
    end

    test "raises ArgumentError for whitespace-padded" do
      assert_raise ArgumentError, "invalid hand notation", fn ->
        Sashite.Hand.parse!(" * ")
      end
    end
  end

  # ============================================================================
  # valid?/1
  # ============================================================================

  describe "valid?/1" do
    test "returns true for \"*\"" do
      assert Sashite.Hand.valid?("*") == true
    end

    test "returns false for empty string" do
      assert Sashite.Hand.valid?("") == false
    end

    test "returns false for \"**\"" do
      assert Sashite.Hand.valid?("**") == false
    end

    test "returns false for CELL coordinate" do
      assert Sashite.Hand.valid?("e4") == false
    end

    test "returns false for whitespace-padded" do
      assert Sashite.Hand.valid?(" * ") == false
    end

    test "returns false for leading whitespace" do
      assert Sashite.Hand.valid?(" *") == false
    end

    test "returns false for trailing whitespace" do
      assert Sashite.Hand.valid?("* ") == false
    end

    test "returns false for random string" do
      assert Sashite.Hand.valid?("hand") == false
    end
  end

  # ============================================================================
  # Security - non-string input for valid?/1
  # ============================================================================

  describe "valid?/1 with non-string input" do
    test "rejects nil" do
      assert Sashite.Hand.valid?(nil) == false
    end

    test "rejects atom :\"*\"" do
      assert Sashite.Hand.valid?(:*) == false
    end

    test "rejects integer" do
      assert Sashite.Hand.valid?(42) == false
    end

    test "rejects list" do
      assert Sashite.Hand.valid?(["*"]) == false
    end

    test "rejects map" do
      assert Sashite.Hand.valid?(%{hand: "*"}) == false
    end

    test "rejects float" do
      assert Sashite.Hand.valid?(3.14) == false
    end

    test "rejects tuple" do
      assert Sashite.Hand.valid?({"*"}) == false
    end
  end

  # ============================================================================
  # Security - malicious input
  # ============================================================================

  describe "valid?/1 with malicious input" do
    test "rejects null byte" do
      assert Sashite.Hand.valid?("*\0") == false
    end

    test "rejects newline" do
      assert Sashite.Hand.valid?("*\n") == false
    end

    test "rejects carriage return" do
      assert Sashite.Hand.valid?("*\r") == false
    end

    test "rejects tab" do
      assert Sashite.Hand.valid?("*\t") == false
    end

    test "rejects unicode lookalike (fullwidth asterisk)" do
      # Fullwidth asterisk U+FF0A
      assert Sashite.Hand.valid?("\uFF0A") == false
    end

    test "rejects zero-width characters" do
      assert Sashite.Hand.valid?("*\u200B") == false
    end
  end

  # ============================================================================
  # Round-trip tests
  # ============================================================================

  describe "round-trip" do
    test "parse returns atom that converts back to valid string" do
      {:ok, atom} = Sashite.Hand.parse("*")
      string = Atom.to_string(atom)
      assert Sashite.Hand.valid?(string) == true
    end

    test "notation/0 converted to string is valid" do
      string = Atom.to_string(Sashite.Hand.notation())
      assert Sashite.Hand.valid?(string) == true
    end

    test "parse of notation/0 as string returns notation/0" do
      string = Atom.to_string(Sashite.Hand.notation())
      {:ok, result} = Sashite.Hand.parse(string)
      assert result == Sashite.Hand.notation()
    end
  end
end

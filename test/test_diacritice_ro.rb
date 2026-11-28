# frozen_string_literal: true

require "minitest/autorun"
require_relative "../lib/diacritice_ro"

class TestDiacriticeRo < Minitest::Test
  def test_normalize_cedilla_to_comma
    assert_equal "și țară", DiacriticeRo.normalize("şi ţară")
  end

  def test_to_ascii_covers_all_ten_letters
    assert_equal "sata", DiacriticeRo.to_ascii(" sătă ")
    assert_equal "Scoala in oras", DiacriticeRo.to_ascii("Școala în oraș")
  end

  def test_same_ignores_case_and_diacritics
    assert DiacriticeRo.same?("ȘCOALĂ", "scoala")
    refute DiacriticeRo.same?("școală", "scală")
  end

  def test_handles_nil_and_empty
    assert_equal "", DiacriticeRo.to_ascii(nil)
    assert_equal "", DiacriticeRo.normalize("")
  end
end

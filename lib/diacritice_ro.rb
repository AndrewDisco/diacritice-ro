# frozen_string_literal: true

# DiacriticeRo - utilitare pentru textul romanesc.
module DiacriticeRo
  CEDILLA_TO_COMMA = {"\u015f" => "\u0219", "\u015e" => "\u0218", "\u0163" => "\u021b", "\u0162" => "\u021a"}.freeze

  ASCII_MAP = {
    "\u0103" => "a", "\u00e2" => "a", "\u00ee" => "i", "\u0219" => "s", "\u021b" => "t",
    "\u0102" => "A", "\u00c2" => "A", "\u00ce" => "I", "\u0218" => "S", "\u021a" => "T",
    "\u015f" => "s", "\u0163" => "t", "\u015e" => "S", "\u0162" => "T"
  }.freeze

  # Inlocuieste diacriticele cu sedila (vechea codificare) cu cele corecte.
  def self.normalize(text)
    text.to_s.gsub(/[\u015f\u015e\u0163\u0162]/, CEDILLA_TO_COMMA)
  end

  # Elimina diacriticele romanesti si returneaza text ASCII.
  def self.to_ascii(text)
    text.to_s.gsub(/[\u0103\u00e2\u00ee\u0219\u021b\u0102\u00c2\u00ce\u0218\u021a\u015f\u0163\u015e\u0162]/, ASCII_MAP)
  end

  # Comparatie fara diacritice (normalizata, fara majuscule).
  def self.same?(a, b)
    to_ascii(normalize(a)).downcase.strip == to_ascii(normalize(b)).downcase.strip
  end
end

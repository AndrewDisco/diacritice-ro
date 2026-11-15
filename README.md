# diacritice-ro

[![Gem Version](https://img.shields.io/gem/v/diacritice-ro)](https://rubygems.org/gems/diacritice-ro)
[![CI](https://github.com/AndrewDisco/diacritice-ro/actions/workflows/ci.yml/badge.svg)](https://github.com/AndrewDisco/diacritice-ro/actions/workflows/ci.yml)

Utilitare mici pentru textul romanesc: normalizarea diacriticelor scrise cu sedila
(s, t cu sedila — codificarea veche, inca des intalnita in baze de date si
exporturi CSV) in diacriticele corecte cu virgula dedesubt si trecerea textului in
ASCII pentru cautare, sortare si indexare.

## Instalare

```sh
gem install diacritice-ro
```

## Utilizare

```ruby
require "diacritice_ro"

DiacriticeRo.normalize("\u015fi \u0163ar\u0103")        # => "și țară"
DiacriticeRo.to_ascii("\u0218coala \u00een ora\u0219")   # => "Scoala in oras"
DiacriticeRo.same?("\u0218COAL\u0102", "scoala")         # => true
```

## API

| Metoda | Ce face |
| --- | --- |
| `normalize(text)` | inlocuieste sedila cu virgula dedesubt |
| `to_ascii(text)` | scoate diacriticele, returneaza text ASCII |
| `same?(a, b)` | compara doua texte ignorand majusculele si diacriticele |

## Licență

MIT

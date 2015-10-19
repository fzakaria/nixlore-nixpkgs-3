From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Improve Unicode coverage
Date: Mon, 19 Oct 2015 02:32:14 +0000
Message-ID: <10470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10470
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives NixOS mostly-complete Unicode 8.0 coverage, together with Noto and Unifont.

George Douros - Egyptian cuneiform, other ancient symbols that aren't in Noto
Hanazono - CJK A-E coverage
Lohit - Updated for Unicode 8.0
OldSindhi, Sampradaya, Maratha Cursive, Tai Ahom, Mro - other obscure Indian fonts
Unifont_upper - Old Permic, a few others
SignWriting - exactly that

The remaining 0.55% of glyphs (673 total):
Multani (38) - no googleable font exists
Warang Citi (84) - no googleable font exists
Pau Cin Hau (57) - no googleable font exists
Tirhuta (82) - [most](http://www.tirhutalipi.4t.com/index.htm) [fonts](http://www.bhashasanchar.org/fontsdev.php) seem to be [clip fonts](https://en.wikipedia.org/wiki/Clip_font), [this](http://www.maithilifonts.in/) has clip fonts and a Bengali overwrite, http://forum.high-logic.com/viewtopic.php?f=16&t=5806 is a placeholder font
Bassa Vah (36) - http://glavyfonts.com/african.html (non-free, clip font), http://web.archive.org/web/20070210143146/http://www.ie-inc.com/vkarmo/bfont.htm (free clip font)
Mende Kikakui (213) - http://glavyfonts.com/african.html (non-free, private use area)
Duployan (143) - http://www.unicode.org/notes/tn37/DuployanProp.ttf, non-free, private use area
Grantha (20) - Sampradaya's coverage is incomplete and layout only works on OSX

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10470
base-commit: 3d6070f0a7aef517b934e49a03c071ba2d5bde30

From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default fonts configuration not working
Date: Fri, 10 Jun 2016 18:27:24 +0000
Message-ID: <16026.c225259577@nixpkgs.nixlore.dev>
In-Reply-To: <16026@nixpkgs.nixlore.dev>
References: <16026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16026#issuecomment-225259577
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `-s` flag to `fc-match` to see where the fonts set in `configuration.nix` appears in the sorted list of matched fonts:

``` shell
$ fc-match -s monospace
DejaVuSansMono.ttf: "DejaVu Sans Mono" "Book"
DejaVuSansMono-Bold.ttf: "DejaVu Sans Mono" "Bold"
luximr.ttf: "Luxi Mono" "Regular"
FreeMono.ttf: "FreeMono" "нормален"
SourceCodePro-Regular.otf: "Source Code Pro" "Regular"
FreeSans.ttf: "FreeSans" "нормален"
FreeSerif.ttf: "FreeSerif" "нормален"
DejaVuSans.ttf: "DejaVu Sans" "Book"
DejaVuSerif.ttf: "DejaVu Serif" "Book"
SourceSansPro-Regular.otf: "Source Sans Pro" "Regular"
LiberationMono-Regular.ttf: "Liberation Mono" "Regular"
Ubuntu-C.ttf: "Ubuntu Condensed" "Regular"
Ubuntu-R.ttf: "Ubuntu" "Regular"
unifont.ttf: "Unifont" "Medium"
DejaVuSerif-Italic.ttf: "DejaVu Serif" "Italic"
LiberationSerif-Italic.ttf: "Liberation Serif" "Italic"
DejaVuSans-BoldOblique.ttf: "DejaVu Sans" "Bold Oblique"
6x13.pcf.gz: "Fixed" "SemiCondensed"
9x15.pcf.gz: "Fixed" "Regular"
```

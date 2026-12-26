From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mupdf: 1.28.5 -> 1.28.7, fix libclang 22+ compatibility
Date: Sat, 26 Dec 2026 19:55:15 +0000
Message-ID: <607703.c8101906106@nixpkgs.nixlore.dev>
In-Reply-To: <607703@nixpkgs.nixlore.dev>
References: <607703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607703#issuecomment-8101906106
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 607703`
Commit: [`045dd602f650ad47043d86b6b0920cc5302c2f22`](https://github.com/NixOS/nixpkgs/commit/045dd602f650ad47043d86b6b0920cc5302c2f22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/045dd602f650ad47043d86b6b0920cc5302c2f22..pull/607703/head))
Merge: [`050ffdb2408dbe679cf6afdada962038439e9b6a`](https://github.com/NixOS/nixpkgs/commit/050ffdb2408dbe679cf6afdada962038439e9b6a)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/51984100513/attempts/1

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- convertx
- kcc
- libretranslate (python314Packages.libretranslate)
- lue
- python314Packages.argos-translate-files
- pdf-mcp
- python315Packages.pymupdf
- python315Packages.cardimpose
- python315Packages.pymupdf4llm
- rayforge
- scantpaper
- termpdfpy

  :white_check_mark: 91 packages built:

- apvlv
- arcan
- arcan-wrapped
- arcan-all-wrapped
- auto-multiple-choice
- beamerpresenter (beamerpresenter-mupdf)
- avrdude
- advi
- cardimpose (python314Packages.cardimpose)
- cat9-wrapped
- cbconvert
- cbconvert-gui
- censor
- browsr
- cups-browsed
- cups-filters
- durden-wrapped
- fancy-cat
- fastcap
- foomatic-db
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- git-sim
- go-away
- img2pdf (python314Packages.img2pdf)
- k2pdfopt
- klipper-firmware
- klipper-flash
- libcupsfilters
- libppd
- librum
- llpp
- manga-cli
- manim (python314Packages.manim)
- manim-slides
- mcomix
- mmixware
- mupdf
- mupdf-headless
- ne
- bluespec
- nuweb
- ocrmypdf (python314Packages.ocrmypdf)
- ocsinventory-agent
- opentx
- haskellPackages.reanimate
- pdf-cli
- newelle
- pdfarranger
- perlPackages.NetCUPS (perl5Packages.NetCUPS)
- pipeworld-wrapped
- plakativ
- prio-wrapped
- ptouch-driver
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3
- python314Packages.llm-fragments-pdf
- python314Packages.llm-pdf-to-images
- python314Packages.manimgl
- python314Packages.pdf2docx
- python314Packages.pymupdf
- python314Packages.pymupdf4llm
- python314Packages.pytikz-allefeld
- python314Packages.svgdigitizer
- ravedude
- sioyek
- splix
- qmk
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- system-config-printer
- texliveMedium
- texpresso
- tinygo
- typ2docx
- xarcan
- xyce
- xyce-parallel
- yosys-bluespec
- zathura (zathuraPkgs.zathuraWrapper, zathura_mupdf)
- zathuraPkgs.zathura_pdf_mupdf
- paperless-ngx
- zettlr
- texliveFullWithDocs

---
### `aarch64-linux`

  :x: 13 packages failed to build:

- convertx
- kcc
- libretranslate (python314Packages.libretranslate)
- lue
- pdf-cli
- python314Packages.argos-translate-files
- pdf-mcp
- python315Packages.cardimpose
- python315Packages.pymupdf
- python315Packages.pymupdf4llm
- rayforge
- termpdfpy
- scantpaper

  :white_check_mark: 87 packages built:

- apvlv
- arcan
- arcan-all-wrapped
- arcan-wrapped
- auto-multiple-choice
- beamerpresenter (beamerpresenter-mupdf)
- advi
- avrdude
- cardimpose (python314Packages.cardimpose)
- cat9-wrapped
- cbconvert
- cbconvert-gui
- censor
- browsr
- cups-browsed
- cups-filters
- durden-wrapped
- fancy-cat
- fastcap
- foomatic-db
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- git-sim
- go-away
- img2pdf (python314Packages.img2pdf)
- k2pdfopt
- klipper-firmware
- klipper-flash
- libcupsfilters
- libppd
- librum
- llpp
- bluespec
- manga-cli
- manim-slides
- mcomix
- mmixware
- mupdf
- mupdf-headless
- ne
- manim (python314Packages.manim)
- nuweb
- haskellPackages.reanimate
- ocsinventory-agent
- opentx
- ocrmypdf (python314Packages.ocrmypdf)
- newelle
- pdfarranger
- perlPackages.NetCUPS (perl5Packages.NetCUPS)
- pipeworld-wrapped
- plakativ
- prio-wrapped
- ptouch-driver
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3
- python314Packages.llm-fragments-pdf
- python314Packages.llm-pdf-to-images
- python314Packages.manimgl
- python314Packages.pdf2docx
- python314Packages.pymupdf
- python314Packages.pymupdf4llm
- python314Packages.pytikz-allefeld
- qmk
- ravedude
- python314Packages.svgdigitizer
- sioyek
- splix
- system-config-printer
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- paperless-ngx
- texliveMedium
- texpresso
- tinygo
- typ2docx
- xarcan
- yosys-bluespec
- zathura (zathuraPkgs.zathuraWrapper, zathura_mupdf)
- zathuraPkgs.zathura_pdf_mupdf
- tests.texlive.binaries
- texliveFullWithDocs

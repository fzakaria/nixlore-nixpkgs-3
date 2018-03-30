From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gecode: 5.0.0 -> 6.0.0
Date: Fri, 30 Mar 2018 03:09:32 +0000
Message-ID: <38096.c377433459@nixpkgs.nixlore.dev>
In-Reply-To: <38096@nixpkgs.nixlore.dev>
References: <38096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38096#issuecomment-377433459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38096&attempt_id=5b2bbec6-ecd1-452d-94cc-130ff0e172a9)

Attempted: gecode

Partial log (click to expand)
```
mkdir -p /nix/store/ivgpdfapvcl1hclw5d0p0f0d22ccpxbg-gecode-6.0.0/bin; \
for_exampleexe="examples/alpha examples/bacp examples/bibd examples/donald examples/efpa examples/eq20 examples/golomb-ruler examples/graph-color examples/grocery examples/ind-set examples/magic-sequence examples/magic-square examples/money examples/ortho-latin examples/partition examples/photo examples/queens examples/sudoku examples/kakuro examples/nonogram examples/pentominoes examples/crowded-chess examples/black-hole examples/minesweeper examples/domino examples/steel-mill examples/sports-league examples/all-interval examples/langford-number examples/warehouses examples/radiotherapy examples/word-square examples/crossword examples/open-shop examples/car-sequencing examples/sat examples/bin-packing examples/knights examples/tsp examples/perfect-square examples/schurs-lemma examples/dominating-queens examples/colored-matrix examples/multi-bin-packing examples/qcp examples/crew examples/golf examples/hamming examples/steiner examples/queen-armies examples/cartesian-heart examples/descartes-folium " ; \
for f in $for_exampleexe; do cp $f /nix/store/ivgpdfapvcl1hclw5d0p0f0d22ccpxbg-gecode-6.0.0/bin; done \

post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ivgpdfapvcl1hclw5d0p0f0d22ccpxbg-gecode-6.0.0/lib  /nix/store/ivgpdfapvcl1hclw5d0p0f0d22ccpxbg-gecode-6.0.0/bin
patching script interpreter paths in /nix/store/ivgpdfapvcl1hclw5d0p0f0d22ccpxbg-gecode-6.0.0
/nix/store/ivgpdfapvcl1hclw5d0p0f0d22ccpxbg-gecode-6.0.0/bin/mzn-gecode: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/ivgpdfapvcl1hclw5d0p0f0d22ccpxbg-gecode-6.0.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idrisPackages: add packages
Date: Tue, 20 Mar 2018 00:35:58 +0000
Message-ID: <37358.c374432543@nixpkgs.nixlore.dev>
In-Reply-To: <37358@nixpkgs.nixlore.dev>
References: <37358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37358#issuecomment-374432543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37358&attempt_id=b3ec12f9-0203-48bd-9019-b9497650d365)

Attempted: idrisPackages.array, idrisPackages.bi, idrisPackages.bifunctors, idrisPackages.bytes, idrisPackages.canvas, idrisPackages.categories, idrisPackages.coda, idrisPackages.config, idrisPackages.comonad, idrisPackages.composition, idrisPackages.containers, idrisPackages.cube, idrisPackages.curses, idrisPackages.data, idrisPackages.derive, idrisPackages.descncrunch, idrisPackages.dict, idrisPackages.electron, idrisPackages.eternal, idrisPackages.farrp, idrisPackages.free, idrisPackages.fsm, idrisPackages.glfw, idrisPackages.graphviz, idrisPackages.hamt, idrisPackages.heyting-algebra, idrisPackages.hezarfen, idrisPackages.http, idrisPackages.http4idris, idrisPackages.iaia, idrisPackages.idrishighlighter, idrisPackages.idrisscript, idrisPackages.ipkgparser, idrisPackages.jheiling-extras, idrisPackages.jheiling-js, idrisPackages.js, idrisPackages.lens, idrisPackages.lightyear, idrisPackages.logic, idrisPackages.mhd, idrisPackages.pacman, idrisPackages.patricia, idrisPackages.permutations, idrisPackages.pfds, idrisPackages.pipes, idrisPackages.posix, idrisPackages.rationals, idrisPackages.recursion_schemes, idrisPackages.refined, idrisPackages.sdl, idrisPackages.sdl2, idrisPackages.semidirect, idrisPackages.setoids, idrisPackages.smproc, idrisPackages.snippets, idrisPackages.software_foundations, idrisPackages.specdris, idrisPackages.tap, idrisPackages.test, idrisPackages.tlhydra, idrisPackages.tomladris, idrisPackages.tp, idrisPackages.tparsec, idrisPackages.transducers, idrisPackages.trees, idrisPackages.union_type, idrisPackages.vecspace, idrisPackages.wl-pprint, idrisPackages.wyvern, idrisPackages.yaml, idrisPackages.yampa

The following builds were skipped because they don't evaluate on x86_64-linux: idrisPackages.console, idrisPackages.dom, idrisPackages.html, idrisPackages.hrtime, idrisPackages.mapping, idrisPackages.protobuf, idrisPackages.webgl, idrisPackages.xhr

Partial log (click to expand)
```
Installing Helper.ibc to /nix/store/z8cz9icvfmmvjahnbd0kwsij93ag7nrn-descncrunch-2017-11-15/libs/descncrunch
Installing Interfaces.ibc to /nix/store/z8cz9icvfmmvjahnbd0kwsij93ag7nrn-descncrunch-2017-11-15/libs/descncrunch
Installing 00descncrunch-idx.ibc to /nix/store/z8cz9icvfmmvjahnbd0kwsij93ag7nrn-descncrunch-2017-11-15/libs/descncrunch
Leaving directory `./src'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z8cz9icvfmmvjahnbd0kwsij93ag7nrn-descncrunch-2017-11-15
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/z8cz9icvfmmvjahnbd0kwsij93ag7nrn-descncrunch-2017-11-15
checking for references to /build in /nix/store/z8cz9icvfmmvjahnbd0kwsij93ag7nrn-descncrunch-2017-11-15...
error: build of '/nix/store/5b08djk8b9is89l5pl6wiavdw7css3rs-trees-2018-03-19.drv', '/nix/store/nx5pwhywrfwk0ljz2cw2fmba4gd0wkj6-cube-2017-07-05.drv', '/nix/store/p095wgv9nw4ahgj92pgb3xxn7ydydvc2-vecspace-2018-01-12.drv', '/nix/store/qrb30m8qkyniziwjw73bn66si6als1x7-bi-2018-01-17.drv' failed
```

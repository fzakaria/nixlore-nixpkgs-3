From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idrisPackages: add packages
Date: Tue, 20 Mar 2018 06:12:31 +0000
Message-ID: <37358.c374487411@nixpkgs.nixlore.dev>
In-Reply-To: <37358@nixpkgs.nixlore.dev>
References: <37358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37358#issuecomment-374487411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37358&attempt_id=ff0db7aa-eaa7-4fae-93ce-3412fd088438)

Attempted: idrisPackages.array, idrisPackages.bi, idrisPackages.bifunctors, idrisPackages.bytes, idrisPackages.canvas, idrisPackages.categories, idrisPackages.coda, idrisPackages.config, idrisPackages.comonad, idrisPackages.composition, idrisPackages.console, idrisPackages.containers, idrisPackages.cube, idrisPackages.curses, idrisPackages.data, idrisPackages.derive, idrisPackages.descncrunch, idrisPackages.dict, idrisPackages.dom, idrisPackages.electron, idrisPackages.eternal, idrisPackages.farrp, idrisPackages.free, idrisPackages.fsm, idrisPackages.glfw, idrisPackages.graphviz, idrisPackages.hamt, idrisPackages.html, idrisPackages.heyting-algebra, idrisPackages.hezarfen, idrisPackages.hrtime, idrisPackages.http, idrisPackages.http4idris, idrisPackages.iaia, idrisPackages.idrishighlighter, idrisPackages.idrisscript, idrisPackages.ipkgparser, idrisPackages.jheiling-extras, idrisPackages.jheiling-js, idrisPackages.js, idrisPackages.lens, idrisPackages.lightyear, idrisPackages.logic, idrisPackages.mhd, idrisPackages.pacman, idrisPackages.patricia, idrisPackages.permutations, idrisPackages.pfds, idrisPackages.pipes, idrisPackages.posix, idrisPackages.protobuf, idrisPackages.rationals, idrisPackages.recursion_schemes, idrisPackages.refined, idrisPackages.sdl, idrisPackages.sdl2, idrisPackages.semidirect, idrisPackages.setoids, idrisPackages.smproc, idrisPackages.snippets, idrisPackages.software_foundations, idrisPackages.specdris, idrisPackages.tap, idrisPackages.test, idrisPackages.tlhydra, idrisPackages.tomladris, idrisPackages.tp, idrisPackages.tparsec, idrisPackages.transducers, idrisPackages.trees, idrisPackages.union_type, idrisPackages.vecspace, idrisPackages.webgl, idrisPackages.wl-pprint, idrisPackages.wyvern, idrisPackages.xhr, idrisPackages.yaml, idrisPackages.yampa

The following builds were skipped because they don't evaluate on x86_64-linux: idrisPackages.mapping

Partial log (click to expand)
```
Installing Functor.ibc to /nix/store/3yy87y2z7bilb0wx80acjjqjrpl4zv1s-trees-2018-03-19/libs/trees
Installing Main.ibc to /nix/store/3yy87y2z7bilb0wx80acjjqjrpl4zv1s-trees-2018-03-19/libs/trees
Installing 00trees-idx.ibc to /nix/store/3yy87y2z7bilb0wx80acjjqjrpl4zv1s-trees-2018-03-19/libs/trees
Leaving directory `./src'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3yy87y2z7bilb0wx80acjjqjrpl4zv1s-trees-2018-03-19
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/3yy87y2z7bilb0wx80acjjqjrpl4zv1s-trees-2018-03-19
checking for references to /build in /nix/store/3yy87y2z7bilb0wx80acjjqjrpl4zv1s-trees-2018-03-19...
error: build of '/nix/store/wvp1b00qydnvsx7cr4zkg7s30wsjjrnb-protobuf-2017-08-12.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogun: disable parallel building
Date: Thu, 05 Apr 2018 21:34:25 +0000
Message-ID: <38488.c379083898@nixpkgs.nixlore.dev>
In-Reply-To: <38488@nixpkgs.nixlore.dev>
References: <38488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38488#issuecomment-379083898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38488&attempt_id=ff394cee-abf1-483a-9fa8-c2f35239cae8)

Attempted: shogun

Partial log (click to expand)
```
shrinking /nix/store/j7s7zkiplsx7jsnc3l3xfb98hrc71b87-ColPack-1.0.10/examples/Basic/color_graph_using_GraphColoringInterface
shrinking /nix/store/j7s7zkiplsx7jsnc3l3xfb98hrc71b87-ColPack-1.0.10/examples/Basic/color_bipartite_graph_using_BipartiteGraphPartialColoringInterface
shrinking /nix/store/j7s7zkiplsx7jsnc3l3xfb98hrc71b87-ColPack-1.0.10/examples/Basic/color_bipartite_graph_using_BipartiteGraphBicoloringInterface
shrinking /nix/store/j7s7zkiplsx7jsnc3l3xfb98hrc71b87-ColPack-1.0.10/lib/libColPack.so.0.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j7s7zkiplsx7jsnc3l3xfb98hrc71b87-ColPack-1.0.10/lib
patching script interpreter paths in /nix/store/j7s7zkiplsx7jsnc3l3xfb98hrc71b87-ColPack-1.0.10
checking for references to /build in /nix/store/j7s7zkiplsx7jsnc3l3xfb98hrc71b87-ColPack-1.0.10...
cannot build derivation '/nix/store/lkcdciyr6rgkgrg4xvc31m3xi5w940nj-shogun-6.0.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lkcdciyr6rgkgrg4xvc31m3xi5w940nj-shogun-6.0.0.drv' failed
```

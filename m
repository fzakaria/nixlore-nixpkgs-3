From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16 -> 1.16.1
Date: Sat, 31 Mar 2018 23:43:00 +0000
Message-ID: <38251.c377731413@nixpkgs.nixlore.dev>
In-Reply-To: <38251@nixpkgs.nixlore.dev>
References: <38251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38251#issuecomment-377731413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38251&attempt_id=25d1a254-2b56-4f6c-b4d7-21615a177670)

Attempted: automake

Partial log (click to expand)
```
cannot build derivation '/nix/store/xifzl7zan2i8ll9iw8c54ywbghvvnghb-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/idfarybg16ysypm97jsw56g8krcl1mhp-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/8pj7lfza95hr2zcab88d53h6yq3d57wd-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gzql8cppvzvsgis4l9rx8a5i8nh8d9w6-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/h6bzm0yi84m4i5p2psfz3lakxkq69j81-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/4dw4vygwz7lb2vkvbqm8rc989qhkfk08-gnum4-1.4.18.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vjhnx072sj9732naas8yyx182sag7ksr-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vf243gki24bm7cf1c9cvlmry771yzh0s-autoconf-2.69.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0pxpad5l8wzw35z6nwxj622ip0nmav67-automake-1.16.1.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0pxpad5l8wzw35z6nwxj622ip0nmav67-automake-1.16.1.drv' failed
```

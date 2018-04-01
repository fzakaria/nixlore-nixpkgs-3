From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn: 1.33 -> 1.34
Date: Sun, 01 Apr 2018 13:48:30 +0000
Message-ID: <38290.c377788130@nixpkgs.nixlore.dev>
In-Reply-To: <38290@nixpkgs.nixlore.dev>
References: <38290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38290#issuecomment-377788130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38290&attempt_id=1652cc14-0cbd-4be5-934d-5715af505643)

Attempted: libidn

Partial log (click to expand)
```
cannot build derivation '/nix/store/lf9bk71nzwxcj3rfw5mpn5zpbw9j5h69-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qxr3mrdqkc170zi7i6a9fb3ng01dns01-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/xifzl7zan2i8ll9iw8c54ywbghvvnghb-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/idfarybg16ysypm97jsw56g8krcl1mhp-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/8pj7lfza95hr2zcab88d53h6yq3d57wd-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gzql8cppvzvsgis4l9rx8a5i8nh8d9w6-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/h6bzm0yi84m4i5p2psfz3lakxkq69j81-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/gzs51s237b7lhhnymc61f30na88i470w-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8l7zxqk13jz6fj7d1nahs2qpfzp2gaap-libidn-1.34.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8l7zxqk13jz6fj7d1nahs2qpfzp2gaap-libidn-1.34.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc861: 8.6.1-alpha2 -> 8.6.1-beta1
Date: Sat, 11 Aug 2018 09:42:05 +0000
Message-ID: <44891.c412264068@nixpkgs.nixlore.dev>
In-Reply-To: <44891@nixpkgs.nixlore.dev>
References: <44891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44891#issuecomment-412264068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44891&attempt_id=c80d81bd-4abe-46ea-9ca9-bff428d077da)

Attempted: haskell.packages.ghc861.integer-logarithms

Partial log (click to expand)
```
config.status: creating base.buildinfo
config.status: creating include/HsBaseConfig.h
config.status: creating include/EventConfig.h
configure: WARNING: unrecognized options: --with-compiler, --with-gmp-includes, --with-gmp-libraries, --with-curses-libraries
"/build/ghc-8.6.0.20180810/inplace/bin/ghc-pkg" update -v0 --force  libraries/base/dist-install/inplace-pkg-config
building of '/nix/store/3il1brh8isyczhkhlr6kmy13pcxyx5c1-ghc-8.6.0.20180810.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/pixdnwlym9myvc3m0m3xc825plsmm00d-hscolour-1.24.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/93mwajqwxx5sdf7mxl4zzji16rnn7ac8-jailbreak-cabal-1.3.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4sg38y4w6a27rblmwc1mi73i45pn09h6-integer-logarithms-1.0.2.1.drv': 3 dependencies couldn't be built
error: build of '/nix/store/4sg38y4w6a27rblmwc1mi73i45pn09h6-integer-logarithms-1.0.2.1.drv' failed
```

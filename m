From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Always apply Aarch64 patch
Date: Tue, 22 May 2018 18:42:39 +0000
Message-ID: <40930.c391098434@nixpkgs.nixlore.dev>
In-Reply-To: <40930@nixpkgs.nixlore.dev>
References: <40930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40930#issuecomment-391098434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40930&attempt_id=dead3eb7-7ede-47d3-9a1a-2875da15c51c)

Attempted: binutils

Partial log (click to expand)
```
cannot build derivation '/nix/store/23px6awsa6plw0y7g454j6zn1v967dby-CF-osx-10.10.5.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/lkda1x4w3in7ak0rjrqxv9pnjgii4jvz-bootstrap-stage4-stdenv-darwin.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/n4jlsqwgssyb365h3nf958y8rjqbxlrb-bootstrap-stage4-stdenv-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/wcv7p6nn9cxvivv6bkcrnhj72g7khb9n-expand-response-params.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l6952drd45qwda4jrr1ympy0qjncsbyn-gnum4-1.4.18.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hvllczl5zlpm6n3lb3zl2fl5s80lkvlb-perl-5.24.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/idjwdpkmi3chgk9jsrp13j0q1hkzfjqv-bison-3.0.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/lfqny1hdpmw724b9jdd780809k0qcbf3-binutils-2.30.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5bg86psxwccvfd5z4n83aq6dk9gnd0wr-binutils-wrapper-2.30.drv': 7 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5bg86psxwccvfd5z4n83aq6dk9gnd0wr-binutils-wrapper-2.30.drv' failed
```

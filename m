From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bup: 0.29.1 -> 0.29.2
Date: Sat, 03 Nov 2018 01:46:41 +0000
Message-ID: <49664.c435551459@nixpkgs.nixlore.dev>
In-Reply-To: <49664@nixpkgs.nixlore.dev>
References: <49664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49664#issuecomment-435551459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49664&attempt_id=d9cd4127-758e-465f-9d66-cdc0eb237bd2)

Attempted: bup

Partial log (click to expand)
```
Installing library in /nix/store/7fdg0d2l0nhqnylk62wifmhi5m9rc5lv-skylighting-0.7.4/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/skylighting-0.7.4-Iw0OavjsnXaI5xpo6AE4t3
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7fdg0d2l0nhqnylk62wifmhi5m9rc5lv-skylighting-0.7.4/lib
patching script interpreter paths in /nix/store/7fdg0d2l0nhqnylk62wifmhi5m9rc5lv-skylighting-0.7.4
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/swmj2wbnr0zy4r9sw60crmycfd6lvaw1-skylighting-0.7.4-doc
cannot build derivation '/nix/store/zyxz054g95151v982ggbi5n927bkmy23-pandoc-2.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fl9h0rz3kk2lpwgnqrciaksp2pczyzs8-bup-0.29.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fl9h0rz3kk2lpwgnqrciaksp2pczyzs8-bup-0.29.2.drv' failed
```

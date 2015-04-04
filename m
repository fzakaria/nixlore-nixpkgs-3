From: "miguel-negrao" <miguel-negrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-mod doesn't build with haskell-ng.packages.ghc7101
Date: Sat, 04 Apr 2015 11:32:17 +0000
Message-ID: <7165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7165
X-GitHub-Login: miguel-negrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On commit
```
commit 3d60f6401fe698262dfb636c506cc635b1c340dc
Author: Charles Strahan <charles.c.strahan@gmail.com>
Date:   Fri Apr 3 18:54:18 2015 -0400

    haskell: fix GHC version check for GHCJS
```
I get
```
[17 of 38] Compiling Language.Haskell.GhcMod.Cradle ( Language/Haskell/GhcMod/Cradle.hs, dist/build/Language/Haskell/GhcMod/Cradle.o )
builder for ‘/nix/store/arwx2pjnhwzqjsgqgb816k044y3ygd00-haskell-ghc-mod-5.2.1.2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/ba4q8zmi0x4wikhxz78j2b7mqffpn4fp-ghc-7.10.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ba4q8zmi0x4wikhxz78j2b7mqffpn4fp-ghc-7.10.1.drv’ failed
/home/miguel/.nix-profile/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7165

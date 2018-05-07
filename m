From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Modular setup hooks
Date: Mon, 07 May 2018 20:58:54 +0000
Message-ID: <40139.c387204504@nixpkgs.nixlore.dev>
In-Reply-To: <40139@nixpkgs.nixlore.dev>
References: <40139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40139#issuecomment-387204504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40139&attempt_id=2e5fcf99-3528-4a7a-a512-0a54172482d6)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/190nn5mlssm8z0jvclig2a2621smbcw2-cctools-port-895.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/wnsn4fjdq23bymqxwrp9prkys51wfrm2-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/48kf92ls06827dcmni2adsiy7bbmyid9-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zfkxsb39m9fcbqni4s6q3a6g6rms6dav-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ag6s2phnm5j915fpb0nmllj6j1wg2bxb-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/h78rrv2yn2f8b3956adg1bzspsa2ka1q-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/lz3bhkvdyjf35l798cdinnp9zl7dwmw9-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9bxrk07qamgjzzfql9zpkgvpfijza43f-clang-wrapper-5.0.2.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/vjlrnb63rmf4x97c90k79h43vj97cmfz-stdenv-darwin.drv': 35 dependencies couldn't be built
error: build of '/nix/store/vjlrnb63rmf4x97c90k79h43vj97cmfz-stdenv-darwin.drv' failed
```

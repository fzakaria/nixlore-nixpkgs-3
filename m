From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Thu, 10 May 2018 22:07:39 +0000
Message-ID: <40040.c388200747@nixpkgs.nixlore.dev>
In-Reply-To: <40040@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#issuecomment-388200747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40040&attempt_id=29428523-e06a-4824-b21b-31de3320e86c)

Attempted: binutils, gnu-config

Partial log (click to expand)
```
cannot build derivation '/nix/store/x0ja55qa3f2l182jjz8k4jm5c9yq86kq-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/v2nd5xf52cbjws0a5x8b68lr69mm3biz-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3wi39h7x65mkf0gmiq6565hc47a52pxj-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/d8rfn2wqw4sahmpbj5wwnr4n23wr4sw2-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mqpapgsgr2gck01mg46ynvgqc2vd9qf2-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/rkw10sig3v21av7sngixzg03w3r8glg5-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/avcs5cc52vcfnd7gh9mxifcfggsyza8x-clang-wrapper-5.0.2.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/8hpvpr0nmry7l8c21wwr9rwrfj2wydxm-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/h0lb6pyhs9sa5m536qai8dy9frcydand-gnu-config-2016-12-31.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/h0lb6pyhs9sa5m536qai8dy9frcydand-gnu-config-2016-12-31.drv', '/nix/store/nhq6iw64lfnslbdp7y24zinyhm7cy87k-binutils-wrapper-2.30.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhall-json_1_2_1: Bump dhall dep
Date: Mon, 02 Jul 2018 09:19:27 +0000
Message-ID: <42862.c401728847@nixpkgs.nixlore.dev>
In-Reply-To: <42862@nixpkgs.nixlore.dev>
References: <42862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42862#issuecomment-401728847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42862&attempt_id=c97f1a24-2a05-4161-b443-0dbb39bec438)

Attempted: haskellPackages.dhall-json_1_2_1

Partial log (click to expand)
```
Preprocessing executable 'dhall' for dhall-1.15.0..
Building executable 'dhall' for dhall-1.15.0..
[1 of 1] Compiling Main             ( dhall/Main.hs, dist/build/dhall/dhall-tmp/Main.o )
Linking dist/build/dhall/dhall ...
clang-5.0: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]
/nix/store/ckq71kkymh1ji2b44xn80wmr7fmi6wr5-clang-wrapper-5.0.2/bin/cc: line 183: /nix/store/bcl9zj60h52p47dy85s326mdrqx52417-clang-5.0.2/bin/clang: Argument list too long
`cc' failed in phase `Linker'. (Exit code: 126)
builder for '/nix/store/6h2dc8d71ygsg960l0pwnh3x63xbhb8r-dhall-1.15.0.drv' failed with exit code 1
cannot build derivation '/nix/store/5fvzhdykf1dzbfxapybg5gsdiqy8k1hb-dhall-json-1.2.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5fvzhdykf1dzbfxapybg5gsdiqy8k1hb-dhall-json-1.2.1.drv' failed
```

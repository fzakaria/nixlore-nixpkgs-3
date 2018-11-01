From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restore cross-patch-shebangs branch
Date: Thu, 01 Nov 2018 19:31:07 +0000
Message-ID: <49608.c435158521@nixpkgs.nixlore.dev>
In-Reply-To: <49608@nixpkgs.nixlore.dev>
References: <49608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49608#issuecomment-435158521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49608&attempt_id=31924d88-8ea1-4056-be5e-2770769eeb8e)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/f1cw7a2ydmqk3vmd0cgnd2d7y2wzgxxy-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mqj3rjxqzcplhy14djq8kl2rf1rnh4c4-bootstrap_cmds-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/g24g0534pv3m8zx1s3ricccw2hf78bx7-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/c20k6xx3byrkvmf8n5yfl1fxsmlly5hw-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/rc7vfc8j4jkc6w9m7l34xc0sfqv7icds-libkrb5-1.15.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/5zllr028nivabm1h063xdipql9r5z4vp-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/8lpzgma5qz86vrzs79vp5b0d5yl27p7l-curl-7.61.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/jaivq2jhdgdmfwnfs34dkha3s74pab1k-swift-corefoundation.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/xhjbz02k0pqfkwdvn1f07gkcjyz26w3y-stdenv-darwin.drv': 42 dependencies couldn't be built
error: build of '/nix/store/xhjbz02k0pqfkwdvn1f07gkcjyz26w3y-stdenv-darwin.drv' failed
```

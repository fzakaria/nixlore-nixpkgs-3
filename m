From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-bt: fix darwin build
Date: Sun, 10 Jun 2018 00:09:31 +0000
Message-ID: <41770.c396008120@nixpkgs.nixlore.dev>
In-Reply-To: <41770@nixpkgs.nixlore.dev>
References: <41770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41770#issuecomment-396008120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41770&attempt_id=7a07bf99-4655-485a-890b-f91b0834f4e4)

Attempted: synapse-bt

Partial log (click to expand)
```
'+fp' is not a recognized feature for this target (ignoring feature)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.26.2-src/src/libsyntax_ext)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
building of '/nix/store/vhmf28hfxpzxa86mja42pi0yd97div6q-rustc-1.26.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/560k72x3gw1gbis2fhxw2dsd9shsivc8-cargo-1.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/30al3ysfidk2n1mi82l6vn4skzdsqw9i-synapse-bt-unstable-2018-06-04.drv': 2 dependencies couldn't be built
error: build of '/nix/store/30al3ysfidk2n1mi82l6vn4skzdsqw9i-synapse-bt-unstable-2018-06-04.drv' failed
```

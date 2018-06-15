From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elisa: 0.1 -> 0.1.80
Date: Fri, 15 Jun 2018 19:49:10 +0000
Message-ID: <42062.c397724744@nixpkgs.nixlore.dev>
In-Reply-To: <42062@nixpkgs.nixlore.dev>
References: <42062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42062#issuecomment-397724744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42062&attempt_id=e33c5bb2-1887-4b9d-9c3b-4b1b637f090b)

Attempted: elisa

Partial log (click to expand)
```
'+fp' is not a recognized feature for this target (ignoring feature)
   Compiling rustc_llvm v0.0.0 (file:///build/rustc-1.26.2-src/src/librustc_llvm)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
building of '/nix/store/zy7z9icamk3ynj4kzmr7w4hcramnrc5r-rustc-1.26.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/ab5mqqi0xqz8vkb159b97463gqvi8zgx-cargo-1.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/81izgx43blpk005xpd6l1ss0m5ii0165-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/haqqw7rxyrkfsxmfgmm0ncjpjn1g1af4-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3qkxl1lb0w7w9bbjz5x8d8hph1inkzjs-elisa-0.1.80.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3qkxl1lb0w7w9bbjz5x8d8hph1inkzjs-elisa-0.1.80.drv' failed
```

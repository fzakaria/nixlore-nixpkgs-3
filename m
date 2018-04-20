From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: 2.42 -> 2.44
Date: Fri, 20 Apr 2018 21:09:24 +0000
Message-ID: <39280.c383223187@nixpkgs.nixlore.dev>
In-Reply-To: <39280@nixpkgs.nixlore.dev>
References: <39280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39280#issuecomment-383223187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39280&attempt_id=a44d8b65-677a-49a6-8f55-94606d38980e)

Attempted: asymptote

Partial log (click to expand)
```
test [run-pass] run-pass-fulldeps/sort-unstable.rs ... ok
test [run-pass] run-pass-fulldeps/syntax-extension-with-dll-deps.rs ... ok
test [run-pass] run-pass-fulldeps/vector-sort-panic-safe.rs ... ok
test [run-pass] run-pass-fulldeps/myriad-closures.rs ... test [run-pass] run-pass-fulldeps/myriad-closures.rs has been running for over 60 seconds
building of '/nix/store/0kb15j7z2jy0d0yc1s8svqks5pcfwbkk-rustc-1.25.0.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/kqnl36wy7ilx71d3nf9h4w2wl4cbp7sn-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m3al2w0rs2pagmkxi073k01j11m2gpyp-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/j0zkfcgsac1wy8hrpqp5dggfjim51fsp-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jlk617pw999mq7ipgcnhq7p8g3c592ai-asymptote-2.44.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jlk617pw999mq7ipgcnhq7p8g3c592ai-asymptote-2.44.drv' failed
```

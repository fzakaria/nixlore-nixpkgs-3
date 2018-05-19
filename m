From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: Fix darwin.
Date: Sat, 19 May 2018 11:42:42 +0000
Message-ID: <40752.c390399382@nixpkgs.nixlore.dev>
In-Reply-To: <40752@nixpkgs.nixlore.dev>
References: <40752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40752#issuecomment-390399382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40752&attempt_id=955426ab-f2b1-4cf3-8b57-45b3d90569f9)

Attempted: alacritty

Partial log (click to expand)
```
shrinking /nix/store/naavp6nvfwv1h0p6lhdrc3jxy28c5dfw-rust_docopt-0.8.1/bin/docopt-wordlist
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/naavp6nvfwv1h0p6lhdrc3jxy28c5dfw-rust_docopt-0.8.1/lib  /nix/store/naavp6nvfwv1h0p6lhdrc3jxy28c5dfw-rust_docopt-0.8.1/bin
patching script interpreter paths in /nix/store/naavp6nvfwv1h0p6lhdrc3jxy28c5dfw-rust_docopt-0.8.1
checking for references to /build in /nix/store/naavp6nvfwv1h0p6lhdrc3jxy28c5dfw-rust_docopt-0.8.1...
cannot build derivation '/nix/store/d7kgazwzbaqqgwwdswm1vpgyqp50mvqk-rust_cargo-0.22.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/jl2mmh0qppppkl3vbimi8aykgjs8fdpx-rust_cargo-vendor-0.1.13.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/f2m00khap98b8sp399r3cysm3y222317-alacritty-unstable-2018-05-09-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4kfy1diilkj7h6ym9r1a760hzcn767vl-alacritty-unstable-2018-05-09.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4kfy1diilkj7h6ym9r1a760hzcn767vl-alacritty-unstable-2018-05-09.drv' failed
```

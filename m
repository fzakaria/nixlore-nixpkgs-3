From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.2.0 -> 1.2.1
Date: Sat, 31 Mar 2018 00:39:07 +0000
Message-ID: <38153.c377652801@nixpkgs.nixlore.dev>
In-Reply-To: <38153@nixpkgs.nixlore.dev>
References: <38153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38153#issuecomment-377652801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38153&attempt_id=b0a5acc0-edc6-4e78-b8a8-4d6a4cf404a6)

Attempted: qutebrowser

Partial log (click to expand)
```
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_mir)
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
   Compiling rustc_lint v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_lint)
building of '/nix/store/whsyh46wr0zfkw420xcc8ffgahszsd80-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/nfjkyviyyy9ly6hq1pj5wzy6qxmd491n-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bbqaq71xj30lggbbbf6calm3g7g56c02-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p6pqwgvm80zsrxbyzpfcyk500f0lfvq5-gst-plugins-bad-1.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0hjhsl89xb2yh8m4w00jk2jg1kbqhjzs-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nh2grbv0kdqlyblxj2sfl5ql7g1frlk7-qutebrowser-1.2.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/nh2grbv0kdqlyblxj2sfl5ql7g1frlk7-qutebrowser-1.2.1.drv' failed
```

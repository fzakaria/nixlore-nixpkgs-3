From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-gtk: 2.4.5 -> 2.4.6
Date: Fri, 06 Apr 2018 04:20:37 +0000
Message-ID: <38498.c379144072@nixpkgs.nixlore.dev>
In-Reply-To: <38498@nixpkgs.nixlore.dev>
References: <38498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38498#issuecomment-379144072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38498&attempt_id=56519340-7d6e-4541-8825-440c4fd5d94d)

Attempted: wireshark-gtk

Partial log (click to expand)
```
   Compiling rustc_typeck v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_typeck)
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
   Compiling rustc_lint v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_lint)
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_mir)
building of '/nix/store/whsyh46wr0zfkw420xcc8ffgahszsd80-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/nfjkyviyyy9ly6hq1pj5wzy6qxmd491n-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bbqaq71xj30lggbbbf6calm3g7g56c02-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0hjhsl89xb2yh8m4w00jk2jg1kbqhjzs-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ijg80byq4zh8v3vr29kdy9szpdbc9w6x-wireshark-gtk-2.4.6.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ijg80byq4zh8v3vr29kdy9szpdbc9w6x-wireshark-gtk-2.4.6.drv' failed
```

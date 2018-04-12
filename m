From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_guake:_0.8.3_=E2=86=92_3.1.0?=
Date: Thu, 12 Apr 2018 10:10:13 +0000
Message-ID: <38642.c380750365@nixpkgs.nixlore.dev>
In-Reply-To: <38642@nixpkgs.nixlore.dev>
References: <38642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38642#issuecomment-380750365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38642&attempt_id=3250fa54-11bf-49e1-8588-16c52b0c5a92)

Attempted: guake

Partial log (click to expand)
```
Building stage1 test artifacts (aarch64-unknown-linux-gnu -> aarch64-unknown-linux-gnu)
   Compiling getopts v0.2.15
   Compiling term v0.0.0 (file:///build/rustc-1.25.0-src/src/libterm)
   Compiling test v0.0.0 (file:///build/rustc-1.25.0-src/src/libtest)
building of '/nix/store/2cckfzwyxm9jfkx2an9xyx7f790kmvy7-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/fikg89s4phgsdy6n3rj5fbkgbfyry5nm-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sz7cph7sv8iv7kmyb5036imnkk8qlmmv-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xc3dpfdn2dzdpkjwjdj7l2r6lx00mc8n-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kz6a7wg5agn6r0r3x16pn2kb3sj18lbi-guake-3.1.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/kz6a7wg5agn6r0r3x16pn2kb3sj18lbi-guake-3.1.0.drv' failed
```

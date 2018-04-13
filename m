From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgtpuzzles: 20171029.69773d8 -> 20180409.d95f476
Date: Fri, 13 Apr 2018 20:18:16 +0000
Message-ID: <38914.c381250093@nixpkgs.nixlore.dev>
In-Reply-To: <38914@nixpkgs.nixlore.dev>
References: <38914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38914#issuecomment-381250093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38914&attempt_id=700d2e67-3d56-426a-8059-6ffcac200020)

Attempted: sgtpuzzles

Partial log (click to expand)
```
   Compiling backtrace v0.3.5
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/2cckfzwyxm9jfkx2an9xyx7f790kmvy7-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/fikg89s4phgsdy6n3rj5fbkgbfyry5nm-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sz7cph7sv8iv7kmyb5036imnkk8qlmmv-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xc3dpfdn2dzdpkjwjdj7l2r6lx00mc8n-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wqdwbw888cnxz8j6x16vmm9jgnndamqy-sgt-puzzles-r20180409.d95f476.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wqdwbw888cnxz8j6x16vmm9jgnndamqy-sgt-puzzles-r20180409.d95f476.drv' failed
```

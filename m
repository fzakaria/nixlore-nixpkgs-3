From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greybird: 3.22.6 -> 3.22.7
Date: Fri, 30 Mar 2018 20:08:49 +0000
Message-ID: <37801.c377611229@nixpkgs.nixlore.dev>
In-Reply-To: <37801@nixpkgs.nixlore.dev>
References: <37801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37801#issuecomment-377611229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37801&attempt_id=746897cf-7c53-4393-8969-2d048534e5dd)

Attempted: greybird

Partial log (click to expand)
```
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_errors)
   Compiling backtrace v0.3.4
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/whsyh46wr0zfkw420xcc8ffgahszsd80-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/nfjkyviyyy9ly6hq1pj5wzy6qxmd491n-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bbqaq71xj30lggbbbf6calm3g7g56c02-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0ijvklsqxhfqvkhffqp9p77ygwsg1b3n-greybird-3.22.7.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0ijvklsqxhfqvkhffqp9p77ygwsg1b3n-greybird-3.22.7.drv' failed
```

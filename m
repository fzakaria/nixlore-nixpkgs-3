From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 21.0.3 -> 21.1.1
Date: Sat, 31 Mar 2018 08:05:13 +0000
Message-ID: <38187.c377675290@nixpkgs.nixlore.dev>
In-Reply-To: <38187@nixpkgs.nixlore.dev>
References: <38187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38187#issuecomment-377675290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38187&attempt_id=1b4cea42-967a-434c-b3f6-e470f1f3f29a)

Attempted: obs-studio

Partial log (click to expand)
```
   Compiling backtrace v0.3.4
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/whsyh46wr0zfkw420xcc8ffgahszsd80-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/nfjkyviyyy9ly6hq1pj5wzy6qxmd491n-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bbqaq71xj30lggbbbf6calm3g7g56c02-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/syp60jp3487fpf730g1bl9zic8dhdvkz-vlc-2.2.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dbwrry4mxbijmvyqf766cqs2pbav20n4-obs-studio-21.1.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/dbwrry4mxbijmvyqf766cqs2pbav20n4-obs-studio-21.1.1.drv' failed
```

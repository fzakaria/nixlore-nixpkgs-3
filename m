From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: 2.41 -> 2.42
Date: Sun, 08 Apr 2018 07:22:10 +0000
Message-ID: <38601.c379527337@nixpkgs.nixlore.dev>
In-Reply-To: <38601@nixpkgs.nixlore.dev>
References: <38601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38601#issuecomment-379527337
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38601&attempt_id=637dc569-a821-4907-9fb4-18c7e0315839)

Attempted: asymptote

Partial log (click to expand)
```
   Compiling rustc_allocator v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_allocator)
   Compiling rustc_lint v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_lint)
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_mir)
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
building of '/nix/store/whsyh46wr0zfkw420xcc8ffgahszsd80-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/nfjkyviyyy9ly6hq1pj5wzy6qxmd491n-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bbqaq71xj30lggbbbf6calm3g7g56c02-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2wv8f7z40qblqrn0id8xay3yj9v7cka1-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dmyv18lwbh96hfpp5sj9d0c8kkngs5zw-asymptote-2.42.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/dmyv18lwbh96hfpp5sj9d0c8kkngs5zw-asymptote-2.42.drv' failed
```

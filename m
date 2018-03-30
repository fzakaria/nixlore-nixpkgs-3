From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rivet: 2.6.0 -> 2.6.0
Date: Fri, 30 Mar 2018 21:08:53 +0000
Message-ID: <38084.c377623837@nixpkgs.nixlore.dev>
In-Reply-To: <38084@nixpkgs.nixlore.dev>
References: <38084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38084#issuecomment-377623837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38084&attempt_id=a03a7ae8-7f47-4687-86ab-020478635d16)

Attempted: rivet

Partial log (click to expand)
```
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
   Compiling rustc_lint v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_lint)
   Compiling rustc_save_analysis v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_save_analysis)
   Compiling rustc_privacy v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_privacy)
building of '/nix/store/whsyh46wr0zfkw420xcc8ffgahszsd80-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/nfjkyviyyy9ly6hq1pj5wzy6qxmd491n-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bbqaq71xj30lggbbbf6calm3g7g56c02-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2wv8f7z40qblqrn0id8xay3yj9v7cka1-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wa0xpqiffn897xmi3s50bbakg90fzqfr-rivet-2.6.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wa0xpqiffn897xmi3s50bbakg90fzqfr-rivet-2.6.0.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.8-12 -> 7.0.8-14
Date: Sat, 27 Oct 2018 19:23:02 +0000
Message-ID: <49298.c433648230@nixpkgs.nixlore.dev>
In-Reply-To: <49298@nixpkgs.nixlore.dev>
References: <49298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49298#issuecomment-433648230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49298&attempt_id=34c070a1-3079-4445-b564-63a8ad1613ae)

Attempted: imagemagick7

Partial log (click to expand)
```
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.30.0-src/src/librustc_errors)
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.30.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.30.0-src/src/libsyntax_ext)
   Compiling rustc_metadata_utils v0.0.0 (file:///build/rustc-1.30.0-src/src/librustc_metadata_utils)
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.30.0-src/src/librustc_mir)
building of '/nix/store/j1yzzw5jg9dpxlrcp5mj8awfgh755byb-rustc-1.30.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/amvxhnkmn7szrbgp5k6zrd9nrms8i7cj-cargo-1.30.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s45nfy009nwq82bh7k6440z6q1ga7d82-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/n88kx61mrxfazh9sjjr29vz3jbin09hi-imagemagick-7.0.8-14.drv': 1 dependencies couldn't be built
error: build of '/nix/store/n88kx61mrxfazh9sjjr29vz3jbin09hi-imagemagick-7.0.8-14.drv' failed
```

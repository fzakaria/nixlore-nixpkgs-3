From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-workbench: 8.0.12 -> 8.0.13
Date: Sat, 27 Oct 2018 11:47:40 +0000
Message-ID: <49234.c433613644@nixpkgs.nixlore.dev>
In-Reply-To: <49234@nixpkgs.nixlore.dev>
References: <49234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49234#issuecomment-433613644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49234&attempt_id=fe03e330-c225-433d-8ee7-4ccadc879119)

Attempted: mysql-workbench

Partial log (click to expand)
```
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.30.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.30.0-src/src/libsyntax_ext)
   Compiling rustc_metadata_utils v0.0.0 (file:///build/rustc-1.30.0-src/src/librustc_metadata_utils)
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.30.0-src/src/librustc_mir)
building of '/nix/store/j1yzzw5jg9dpxlrcp5mj8awfgh755byb-rustc-1.30.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/amvxhnkmn7szrbgp5k6zrd9nrms8i7cj-cargo-1.30.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s45nfy009nwq82bh7k6440z6q1ga7d82-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vqhk2zgl0hiy6s1k22mnb54xjlzbxf55-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d7ra5f0sd5372am40i3a4xc669nil0kn-mysql-workbench-8.0.13.drv': 1 dependencies couldn't be built
error: build of '/nix/store/d7ra5f0sd5372am40i3a4xc669nil0kn-mysql-workbench-8.0.13.drv' failed
```

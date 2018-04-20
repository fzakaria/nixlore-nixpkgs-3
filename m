From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl_0_3: 0.3.30 -> 0.3.34
Date: Fri, 20 Apr 2018 13:34:31 +0000
Message-ID: <39241.c383097530@nixpkgs.nixlore.dev>
In-Reply-To: <39241@nixpkgs.nixlore.dev>
References: <39241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39241#issuecomment-383097530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39241&attempt_id=946f0ad2-d236-4757-9216-b25a9a49c845)

Attempted: gegl_0_3

Partial log (click to expand)
```
   Compiling rustc_data_structures v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/librustc_data_structures)
   Compiling rls-data v0.15.0
   Compiling flate2 v1.0.1
   Compiling syntax_pos v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/libsyntax_pos)
   Compiling rustc_errors v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/librustc_errors)
building of '/nix/store/0xbchrdwp5is09d5pbg1pnx9j1hwlqfb-rustc-1.25.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/5nblg8dg0j4idrhsjy5grsz3w8racy3b-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hf0h4yscfl5q23gm5yrb9mc89v17gk6d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/402rzg4fx48k6ssqdgvmrjbk62ajvhz1-gegl-0.3.34.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/402rzg4fx48k6ssqdgvmrjbk62ajvhz1-gegl-0.3.34.drv' failed
```

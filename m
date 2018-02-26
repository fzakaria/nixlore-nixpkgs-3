From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.5.3 -> 0.5.4
Date: Mon, 26 Feb 2018 22:13:15 +0000
Message-ID: <35678.c368669679@nixpkgs.nixlore.dev>
In-Reply-To: <35678@nixpkgs.nixlore.dev>
References: <35678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35678#issuecomment-368669679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35678&attempt_id=af95b120-3f2f-4b43-8041-896c86fe2e6e)

Partial log (click to expand)
```
   Compiling backtrace v0.3.4
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/sam8v5ghrw3f6fcgi62spiykzmmbzvhf-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/4iasji3r61qj311d7455ss0vgd01bwrd-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hm74difdwvsc3z1zqmkm8inq2903vxc3-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qx89va94wpv2z1xb3cxibrn0mwiwhspm-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3fklrc2iih7v19kilv7x420qvid630j4-sequeler-0.5.4.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3fklrc2iih7v19kilv7x420qvid630j4-sequeler-0.5.4.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspades: 0.1.1b -> 0.1.2
Date: Wed, 28 Feb 2018 10:46:09 +0000
Message-ID: <35941.c369200895@nixpkgs.nixlore.dev>
In-Reply-To: <35941@nixpkgs.nixlore.dev>
References: <35941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35941#issuecomment-369200895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35941&attempt_id=f1218caa-f9bb-4627-a85b-f51151e0e09a)

Partial log (click to expand)
```
   Compiling backtrace v0.3.4
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/r0lzxfinfj4zpza29cvc9pj1sl28178r-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/pb2djlbc65vsdxms17jzkmikrqh9xq7s-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ikcfw3k6dq0sf3ll7q4smi6s590n929m-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wnf91ddlsdpcv2458akqj0j923krqvlz-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xmngvqywh6l4dl0dyf0xir7wjnds34y3-openspades-0.1.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xmngvqywh6l4dl0dyf0xir7wjnds34y3-openspades-0.1.2.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Tue, 29 May 2018 11:13:11 +0000
Message-ID: <40925.c392739974@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#issuecomment-392739974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40925&attempt_id=e0bf7f7b-f087-42dc-b6aa-06f88513407c)

Attempted: invoice2data

Partial log (click to expand)
```
   Compiling backtrace v0.3.5
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/04rc3rxknhf3gpxs0f4l37b6l7hh9kxi-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/jpc25qranb2dz8vxwf1n6dg594ssi8yc-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z3xnlqrxr3wn48r2swfayhiamdjz0fsh-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5aafr1bp1vnr9l9awyi3wjgz6qnjvaz5-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kz29abrwkbdvv4p8wfnvc2wxnfzhf4dw-python3.6-invoice2data-0.2.93.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/kz29abrwkbdvv4p8wfnvc2wxnfzhf4dw-python3.6-invoice2data-0.2.93.drv' failed
```

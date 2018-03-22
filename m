From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment.efl: 1.20.6 -> 1.20.7
Date: Thu, 22 Mar 2018 19:36:48 +0000
Message-ID: <37416.c375431699@nixpkgs.nixlore.dev>
In-Reply-To: <37416@nixpkgs.nixlore.dev>
References: <37416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37416#issuecomment-375431699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37416&attempt_id=ca1b0c58-7036-4fd0-a570-71a110de7622)

Attempted: enlightenment.efl, enlightenment.enlightenment, enlightenment.terminology

Partial log (click to expand)
```
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/4yxdvprqnypfv2mrbqi5khk8jw3f4c16-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hki2ig6iy3nj553a7jd79hxqxy77pjpk-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hp315g8zfa5avy73g8b8ljbcclq8b766-efl-1.20.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hyzwfs7kb46rywn0f8jbzs761z0a3xkj-enlightenment-0.22.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ciyksbmz0lwpwhhhzyjs0kap99xw7a52-terminology-1.1.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ciyksbmz0lwpwhhhzyjs0kap99xw7a52-terminology-1.1.1.drv', '/nix/store/hp315g8zfa5avy73g8b8ljbcclq8b766-efl-1.20.7.drv', '/nix/store/hyzwfs7kb46rywn0f8jbzs761z0a3xkj-enlightenment-0.22.2.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.anthy: 1.5.9 -> 1.5.10
Date: Thu, 22 Mar 2018 21:37:00 +0000
Message-ID: <37649.c375465844@nixpkgs.nixlore.dev>
In-Reply-To: <37649@nixpkgs.nixlore.dev>
References: <37649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37649#issuecomment-375465844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37649&attempt_id=e8bf6722-3eb2-4861-92bb-4c4f4384f646)

Attempted: ibus-engines.anthy

Partial log (click to expand)
```
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/4yxdvprqnypfv2mrbqi5khk8jw3f4c16-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hki2ig6iy3nj553a7jd79hxqxy77pjpk-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/c39q7fs6n4011ih6isfchy393379wd4y-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nph7w7w51xwb5c6i6pim7img7i494yq3-ibus-1.5.17.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/506x8yr4ibmwpz323m4adphnrq2xh78z-ibus-anthy-1.5.10.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/506x8yr4ibmwpz323m4adphnrq2xh78z-ibus-anthy-1.5.10.drv' failed
```

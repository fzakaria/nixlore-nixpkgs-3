From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-pass: 1.5.3 -> 2.0.1
Date: Mon, 26 Mar 2018 05:22:00 +0000
Message-ID: <37839.c376049526@nixpkgs.nixlore.dev>
In-Reply-To: <37839@nixpkgs.nixlore.dev>
References: <37839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37839#issuecomment-376049526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37839&attempt_id=f539e424-1130-4563-b81f-3b04552f3b61)

Attempted: rofi-pass

Partial log (click to expand)
```
   Compiling backtrace v0.3.4
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/68kg61kq3qlbfxdjan2s7hrd0fidyxri-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2fvhpqf8jjcdzvifkpipb5r41pwvxl2d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yjpncsxly77hwlp92fwg7w2id0j0v8y0-rofi-1.5.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/849nxnhhpj7vhvd81qp6n1g1gavs1izp-rofi-pass-2.0.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/849nxnhhpj7vhvd81qp6n1g1gavs1izp-rofi-pass-2.0.1.drv' failed
```

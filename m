From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 2.4.1 -> 2.4.2
Date: Sun, 25 Mar 2018 21:01:25 +0000
Message-ID: <37788.c376003058@nixpkgs.nixlore.dev>
In-Reply-To: <37788@nixpkgs.nixlore.dev>
References: <37788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37788#issuecomment-376003058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37788&attempt_id=5627c61d-0479-4358-9f61-d6b13071a245)

Attempted: darktable

Partial log (click to expand)
```
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/68kg61kq3qlbfxdjan2s7hrd0fidyxri-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2fvhpqf8jjcdzvifkpipb5r41pwvxl2d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/92wjazfxwjpwv6zkqr6xkdxcy1illhny-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v3lcrkp75gsvzdamwgdnfz802q8hvph6-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jd99116aq5lriwnh7v0sx6iz3j3wlwxw-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4apl9dh2ll6aczf382kw8b3bmdwfz4dw-darktable-2.4.2.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4apl9dh2ll6aczf382kw8b3bmdwfz4dw-darktable-2.4.2.drv' failed
```

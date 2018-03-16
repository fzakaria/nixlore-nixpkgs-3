From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: unstable-2018-02-11 -> unstable-2018-03-10
Date: Fri, 16 Mar 2018 08:23:38 +0000
Message-ID: <37160.c373638496@nixpkgs.nixlore.dev>
In-Reply-To: <37160@nixpkgs.nixlore.dev>
References: <37160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37160#issuecomment-373638496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37160&attempt_id=fddc2aa4-a6c2-4736-9a29-a49afacda66d)

Attempted: dino

Partial log (click to expand)
```
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/s0hkdig33x6qg4bka8wg9958wsyk2m9j-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vkmg0srjky30cmghj8h7p7in40c8765a-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hfv4g39gn4ncbjsm0gpm93hm6j6dy0gy-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sfccsh0cbvb96k1ajgyazl07l9hb6ldh-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m8fcymqpdbsmq5kq2zrq5mh016k3w51f-adwaita-icon-theme-3.26.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8fdlmvnha9fn0qvpc3vf53sb17nqwisg-dino-unstable-2018-03-10.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8fdlmvnha9fn0qvpc3vf53sb17nqwisg-dino-unstable-2018-03-10.drv' failed
```

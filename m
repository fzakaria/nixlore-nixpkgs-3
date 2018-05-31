From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update tryton 4 8
Date: Thu, 31 May 2018 08:00:25 +0000
Message-ID: <41280.c393445195@nixpkgs.nixlore.dev>
In-Reply-To: <41280@nixpkgs.nixlore.dev>
References: <41280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41280#issuecomment-393445195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41280&attempt_id=a0a990b8-d971-4a0d-a70c-3db2c8f7ce6a)

Attempted: tryton, trytond

Partial log (click to expand)
```
   Compiling alloc v0.0.0 (file:///build/rustc-1.25.0-src/src/liballoc)
   Compiling panic_unwind v0.0.0 (file:///build/rustc-1.25.0-src/src/libpanic_unwind)
   Compiling alloc_system v0.0.0 (file:///build/rustc-1.25.0-src/src/liballoc_system)
building of '/nix/store/7yx1x18p9b8yng991pknrf46mz84qf44-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/d2wdy21mav0ws9irk2pflzjzjw4r4y8y-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d7yxili5h426r90dk1lgsi4iakg39vlm-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xfwnpr79430fzf9whq9mzdmb2cfrm97y-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/02bhmamd6srkvcvg05w9s4jm70nkq9rx-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4m89iybjbn36gxp7c334z02ka0r3yhny-tryton-4.8.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4m89iybjbn36gxp7c334z02ka0r3yhny-tryton-4.8.2.drv' failed
```

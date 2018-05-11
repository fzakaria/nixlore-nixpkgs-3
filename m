From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtmanager: add missing virt-install runtime dependencies
Date: Fri, 11 May 2018 21:59:40 +0000
Message-ID: <40380.c388496387@nixpkgs.nixlore.dev>
In-Reply-To: <40380@nixpkgs.nixlore.dev>
References: <40380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40380#issuecomment-388496387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40380&attempt_id=205a9094-ee15-4239-8357-1745f9ffa99e)

Attempted: virtmanager

Partial log (click to expand)
```
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/6bhb5q083wm9wqgfmhfik4x99nmrmmwp-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/v6ibjn8kg7xbj3ayhf08caqk13wnwj39-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jrj3zpcll20xh7ymlfqlyjyhjj9xwzr1-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/axb6rhl75fi4aafvyvkl5wavhwhl4ypr-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x28y9swfsgq008518a0mrwp50fqrcgfn-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1r2zqznx9dm9nj2yr018www7jn3prdn5-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/45d8w7wln74lzjbm6jlfnfzh4g8g0vw5-virt-manager-1.5.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/45d8w7wln74lzjbm6jlfnfzh4g8g0vw5-virt-manager-1.5.1.drv' failed
```

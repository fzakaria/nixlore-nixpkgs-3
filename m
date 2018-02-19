From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtmanager: 1.4.3 -> 1.5.0, cleanup dependencies
Date: Mon, 19 Feb 2018 10:40:25 +0000
Message-ID: <35151.c366651143@nixpkgs.nixlore.dev>
In-Reply-To: <35151@nixpkgs.nixlore.dev>
References: <35151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35151#issuecomment-366651143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35151&attempt_id=d2c9375f-e5bb-4a69-8b9d-60cbe9c207bd)

Partial log (click to expand)
```
   Compiling compiler_builtins v0.0.0 (file:///build/rustc-1.22.1-src/src/rustc/compiler_builtins_shim)
   Compiling std v0.0.0 (file:///build/rustc-1.22.1-src/src/libstd)
building of '/nix/store/6l7diahpwvbvv3dv15yxq8naazvzl94n-rustc-1.22.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/s0giclzdy862yfnhm4x52fkxr1z4jdd9-cargo-0.23.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zgas64322n7nnrcwfmsd2gi8aqp1m3hr-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/h3dxkc87yq4bhp777sq19q6hz2g0r385-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cfqmms98nnxv2q2993alv14lb3xnav2a-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ikl6s98pwaqpib7bh7wghg1ikwbwp02a-adwaita-icon-theme-3.26.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/j7cp9jnkkb4d4ld3crbj0hchgc4w5dqm-virt-manager-1.5.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/j7cp9jnkkb4d4ld3crbj0hchgc4w5dqm-virt-manager-1.5.0.drv' failed
```

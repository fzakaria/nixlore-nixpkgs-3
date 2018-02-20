From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtmanager: 1.4.3 -> 1.5.0, cleanup dependencies
Date: Tue, 20 Feb 2018 12:19:40 +0000
Message-ID: <35151.c366960365@nixpkgs.nixlore.dev>
In-Reply-To: <35151@nixpkgs.nixlore.dev>
References: <35151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35151#issuecomment-366960365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35151&attempt_id=0b0e11b8-c95f-4d7c-acd8-7b8db8bc1faf)

Partial log (click to expand)
```
test [compile-fail] compile-fail-fulldeps/plugin-plus-extern-crate.rs ... ok
test [compile-fail] compile-fail-fulldeps/proc-macro/feature-gate-proc_macro.rs ... ok
building of '/nix/store/2nc60icc2px3rxppyhg7xha6kskhnz55-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/395mrkfxi7jjqnciqhlxrjnyiija6p2w-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/60v9zv5mc5yp57wl55bwk82ixzn1nmmf-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3d7ibcivc2psm4innm7nwz0qdwgh0lj4-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m19am2ma00n12vssqa1cindi8glimys4-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qdrf8ia1bazbgvhvi1bsaaqfd02c9xdv-adwaita-icon-theme-3.26.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/izrn4jkpw61g9yqqq7w46cwcshj8l9yg-virt-manager-1.5.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/izrn4jkpw61g9yqqq7w46cwcshj8l9yg-virt-manager-1.5.0.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Carnix: 0.7.2 -> 0.8.10
Date: Wed, 24 Oct 2018 19:59:37 +0000
Message-ID: <40587.c432806842@nixpkgs.nixlore.dev>
In-Reply-To: <40587@nixpkgs.nixlore.dev>
References: <40587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40587#issuecomment-432806842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40587&attempt_id=6fe333ac-35dc-44df-9b05-473781b37437)

Attempted: carnix, cargo-vendor

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5zn9gwsaj8nxq6qhjrddnn3250c6fn7f-rust_cargo-vendor-0.1.13
shrinking /nix/store/5zn9gwsaj8nxq6qhjrddnn3250c6fn7f-rust_cargo-vendor-0.1.13/bin/cargo-vendor
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5zn9gwsaj8nxq6qhjrddnn3250c6fn7f-rust_cargo-vendor-0.1.13/lib  /nix/store/5zn9gwsaj8nxq6qhjrddnn3250c6fn7f-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/5zn9gwsaj8nxq6qhjrddnn3250c6fn7f-rust_cargo-vendor-0.1.13
checking for references to /build in /nix/store/5zn9gwsaj8nxq6qhjrddnn3250c6fn7f-rust_cargo-vendor-0.1.13...
/nix/store/s2qfc76pj4r8y92bgbsmp7bap9qjkwf0-rust_carnix-0.8.9
/nix/store/5zn9gwsaj8nxq6qhjrddnn3250c6fn7f-rust_cargo-vendor-0.1.13
```

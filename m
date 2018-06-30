From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distrobuilder: 2018_04_28 -> 2018_06_29
Date: Sat, 30 Jun 2018 16:45:09 +0000
Message-ID: <42810.c401552453@nixpkgs.nixlore.dev>
In-Reply-To: <42810@nixpkgs.nixlore.dev>
References: <42810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42810#issuecomment-401552453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42810&attempt_id=48099c28-66b8-4458-8735-34e4c9dcd793)

Attempted: distrobuilder

Partial log (click to expand)
```
shrinking /nix/store/6aazmp6khmdj5zr6xs1vmrvqir5i7myv-distrobuilder-2018_06_29-bin/bin/.distrobuilder-wrapped
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6aazmp6khmdj5zr6xs1vmrvqir5i7myv-distrobuilder-2018_06_29-bin/bin
patching script interpreter paths in /nix/store/6aazmp6khmdj5zr6xs1vmrvqir5i7myv-distrobuilder-2018_06_29-bin
checking for references to /build in /nix/store/6aazmp6khmdj5zr6xs1vmrvqir5i7myv-distrobuilder-2018_06_29-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/2i41giz1i8fnljjzzr8rcnzw57iqckf6-distrobuilder-2018_06_29
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2i41giz1i8fnljjzzr8rcnzw57iqckf6-distrobuilder-2018_06_29
checking for references to /build in /nix/store/2i41giz1i8fnljjzzr8rcnzw57iqckf6-distrobuilder-2018_06_29...
/nix/store/6aazmp6khmdj5zr6xs1vmrvqir5i7myv-distrobuilder-2018_06_29-bin
```

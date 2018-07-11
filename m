From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks: 2.7.6 -> 2.7.7
Date: Wed, 11 Jul 2018 05:12:29 +0000
Message-ID: <43320.c404047095@nixpkgs.nixlore.dev>
In-Reply-To: <43320@nixpkgs.nixlore.dev>
References: <43320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43320#issuecomment-404047095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43320&attempt_id=59089cca-116e-40b9-9dbc-61a8aef181d5)

Attempted: udisks

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y27p92wzwfpl76smx224khf4qx7wz5p6-udisks-2.7.7-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y27p92wzwfpl76smx224khf4qx7wz5p6-udisks-2.7.7-dev/lib
patching script interpreter paths in /nix/store/y27p92wzwfpl76smx224khf4qx7wz5p6-udisks-2.7.7-dev
checking for references to /build in /nix/store/y27p92wzwfpl76smx224khf4qx7wz5p6-udisks-2.7.7-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/5xs0ammmfpm9f0lf2jrkgdrhzqvvm4yb-udisks-2.7.7-devdoc
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5xs0ammmfpm9f0lf2jrkgdrhzqvvm4yb-udisks-2.7.7-devdoc
checking for references to /build in /nix/store/5xs0ammmfpm9f0lf2jrkgdrhzqvvm4yb-udisks-2.7.7-devdoc...
/nix/store/wrrhzyiid36dl9viwld1xck7i08gn0y9-udisks-2.7.7
```

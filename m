From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.1 -> 1.7.2
Date: Wed, 13 Jun 2018 16:40:15 +0000
Message-ID: <41933.c397005433@nixpkgs.nixlore.dev>
In-Reply-To: <41933@nixpkgs.nixlore.dev>
References: <41933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41933#issuecomment-397005433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41933&attempt_id=381ef52d-d706-4a5f-beeb-a030539afb33)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kcwrnb1ngrwvgmkdmwi314dmkwin2fpd-unbound-1.7.2-lib/lib
patching script interpreter paths in /nix/store/kcwrnb1ngrwvgmkdmwi314dmkwin2fpd-unbound-1.7.2-lib
checking for references to /build in /nix/store/kcwrnb1ngrwvgmkdmwi314dmkwin2fpd-unbound-1.7.2-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/amza3j9d9526gyrwdi9shq50y26a4drl-unbound-1.7.2-man
gzipping man pages under /nix/store/amza3j9d9526gyrwdi9shq50y26a4drl-unbound-1.7.2-man/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/amza3j9d9526gyrwdi9shq50y26a4drl-unbound-1.7.2-man
checking for references to /build in /nix/store/amza3j9d9526gyrwdi9shq50y26a4drl-unbound-1.7.2-man...
/nix/store/qxm6gjksm99k1p9kfwp8k1syc8wzyg2l-unbound-1.7.2
```

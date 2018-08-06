From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich2: cleanup derivation, rename to mpich
Date: Mon, 06 Aug 2018 14:39:31 +0000
Message-ID: <44555.c410731042@nixpkgs.nixlore.dev>
In-Reply-To: <44555@nixpkgs.nixlore.dev>
References: <44555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44555#issuecomment-410731042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44555&attempt_id=18d03479-66cf-4dbc-9909-908dea306229)

Attempted: mpich

Partial log (click to expand)
```
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/private/tmp/nix-build-mpich-3.2.1.drv-0/mpich-3.2.1/examples'
make[2]: Leaving directory '/private/tmp/nix-build-mpich-3.2.1.drv-0/mpich-3.2.1/examples'
make[1]: Leaving directory '/private/tmp/nix-build-mpich-3.2.1.drv-0/mpich-3.2.1'
post-installation fixup
fix rpath: /nix/store/sply1rh5zfmlb5k43jqdpxll8a63hday-mpich-3.2.1/bin/mpichversion
/nix/store/nqc6apq24v1qll6a69bj3yh1ipwz26zs-stdenv-darwin/setup: line 108: patchelf: command not found
builder for '/nix/store/mqjyxq2n21mdmbx5kf3j7yzwfm6s0dnp-mpich-3.2.1.drv' failed with exit code 127
error: build of '/nix/store/mqjyxq2n21mdmbx5kf3j7yzwfm6s0dnp-mpich-3.2.1.drv' failed
```

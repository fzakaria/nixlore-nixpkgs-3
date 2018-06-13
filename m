From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.1 -> 1.7.2
Date: Wed, 13 Jun 2018 17:16:13 +0000
Message-ID: <41933.c397016548@nixpkgs.nixlore.dev>
In-Reply-To: <41933@nixpkgs.nixlore.dev>
References: <41933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41933#issuecomment-397016548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41933&attempt_id=2680860a-bf4e-490f-a3c3-23b9d98b2c07)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/9izld2rdcq40lvlf6vjvyf2ps9vsn6bp-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2qax3xv8ydnwicm4p5615zp74cr1ycki-unbound-1.7.2-lib/lib
patching script interpreter paths in /nix/store/2qax3xv8ydnwicm4p5615zp74cr1ycki-unbound-1.7.2-lib
checking for references to /build in /nix/store/2qax3xv8ydnwicm4p5615zp74cr1ycki-unbound-1.7.2-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/y6vzyb0pgsf8i48s9l4wmay6z28jvcw9-unbound-1.7.2-man
gzipping man pages under /nix/store/y6vzyb0pgsf8i48s9l4wmay6z28jvcw9-unbound-1.7.2-man/share/man/
strip is /nix/store/9izld2rdcq40lvlf6vjvyf2ps9vsn6bp-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/y6vzyb0pgsf8i48s9l4wmay6z28jvcw9-unbound-1.7.2-man
checking for references to /build in /nix/store/y6vzyb0pgsf8i48s9l4wmay6z28jvcw9-unbound-1.7.2-man...
/nix/store/ak1f505rppqla444mls316bfjpd09x5m-unbound-1.7.2
```

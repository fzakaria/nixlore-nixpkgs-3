From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchelf: 0.10-pre-20180108 -> 0.10-pre-20180509, minor touchup
Date: Wed, 22 Aug 2018 00:20:03 +0000
Message-ID: <45449.c414864057@nixpkgs.nixlore.dev>
In-Reply-To: <45449@nixpkgs.nixlore.dev>
References: <45449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45449#issuecomment-414864057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45449&attempt_id=232f38dc-b7f0-489f-a303-abfcfe8e05db)

Attempted: patchelf, patchelfUnstable

Partial log (click to expand)
```
 /nix/store/rm5hs2mg6rw6p1j2fsaiyx4jnspr3qxs-coreutils-8.29/bin/install -c -m 644 patchelf.1 '/nix/store/79crlgbirdlxh5cj5am2a6r5k1jych0z-patchelf-0.10-pre-20180509/share/man/man1'
make[2]: Leaving directory '/private/tmp/nix-build-patchelf-0.10-pre-20180509.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-patchelf-0.10-pre-20180509.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/79crlgbirdlxh5cj5am2a6r5k1jych0z-patchelf-0.10-pre-20180509/share/man/
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/79crlgbirdlxh5cj5am2a6r5k1jych0z-patchelf-0.10-pre-20180509/bin
patching script interpreter paths in /nix/store/79crlgbirdlxh5cj5am2a6r5k1jych0z-patchelf-0.10-pre-20180509
/nix/store/4g22syzwd29qi5bvda2dvq66cm1xfk8c-patchelf-0.9
/nix/store/79crlgbirdlxh5cj5am2a6r5k1jych0z-patchelf-0.10-pre-20180509
```

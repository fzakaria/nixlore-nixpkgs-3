From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.25 -> 1.25.1
Date: Fri, 24 Aug 2018 06:19:43 +0000
Message-ID: <45546.c415662919@nixpkgs.nixlore.dev>
In-Reply-To: <45546@nixpkgs.nixlore.dev>
References: <45546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45546#issuecomment-415662919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45546&attempt_id=3008c0b7-e390-412b-8d69-3eb8ef10701e)

Attempted: pkcs11helper

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/rm5hs2mg6rw6p1j2fsaiyx4jnspr3qxs-coreutils-8.29/bin/mkdir -p '/nix/store/j36rgqmhxn760qjabb4fd5h53m8dsh95-pkcs11-helper-1.25.1/share/doc/pkcs11-helper'
 /nix/store/rm5hs2mg6rw6p1j2fsaiyx4jnspr3qxs-coreutils-8.29/bin/install -c -m 644 README COPYING.GPL COPYING.BSD COPYING '/nix/store/j36rgqmhxn760qjabb4fd5h53m8dsh95-pkcs11-helper-1.25.1/share/doc/pkcs11-helper'
make[2]: Leaving directory '/private/tmp/nix-build-pkcs11-helper-1.25.1.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-pkcs11-helper-1.25.1.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/j36rgqmhxn760qjabb4fd5h53m8dsh95-pkcs11-helper-1.25.1/share/man/
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/j36rgqmhxn760qjabb4fd5h53m8dsh95-pkcs11-helper-1.25.1/lib
patching script interpreter paths in /nix/store/j36rgqmhxn760qjabb4fd5h53m8dsh95-pkcs11-helper-1.25.1
```

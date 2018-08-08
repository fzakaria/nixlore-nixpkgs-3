From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.24 -> 1.25
Date: Wed, 08 Aug 2018 18:25:27 +0000
Message-ID: <44727.c411505009@nixpkgs.nixlore.dev>
In-Reply-To: <44727@nixpkgs.nixlore.dev>
References: <44727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44727#issuecomment-411505009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44727&attempt_id=0b38b5d9-16e0-47b1-aa64-92094701c628)

Attempted: pkcs11helper

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9hqi2glmmknv1ai05m1phq5ksy84yqsl-pkcs11-helper-1.25
shrinking /nix/store/9hqi2glmmknv1ai05m1phq5ksy84yqsl-pkcs11-helper-1.25/lib/libpkcs11-helper.so.1.0.0
gzipping man pages under /nix/store/9hqi2glmmknv1ai05m1phq5ksy84yqsl-pkcs11-helper-1.25/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9hqi2glmmknv1ai05m1phq5ksy84yqsl-pkcs11-helper-1.25/lib
patching script interpreter paths in /nix/store/9hqi2glmmknv1ai05m1phq5ksy84yqsl-pkcs11-helper-1.25
checking for references to /build in /nix/store/9hqi2glmmknv1ai05m1phq5ksy84yqsl-pkcs11-helper-1.25...
/nix/store/9hqi2glmmknv1ai05m1phq5ksy84yqsl-pkcs11-helper-1.25
```

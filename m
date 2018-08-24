From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.25 -> 1.25.1
Date: Fri, 24 Aug 2018 06:19:31 +0000
Message-ID: <45546.c415662872@nixpkgs.nixlore.dev>
In-Reply-To: <45546@nixpkgs.nixlore.dev>
References: <45546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45546#issuecomment-415662872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45546&attempt_id=fcb973d0-e685-4f0c-a8d0-f4fb0005d6b8)

Attempted: pkcs11helper

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1r95880xb2x2z1yj53zavq9vr35626lp-pkcs11-helper-1.25.1
shrinking /nix/store/1r95880xb2x2z1yj53zavq9vr35626lp-pkcs11-helper-1.25.1/lib/libpkcs11-helper.so.1.0.0
gzipping man pages under /nix/store/1r95880xb2x2z1yj53zavq9vr35626lp-pkcs11-helper-1.25.1/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/1r95880xb2x2z1yj53zavq9vr35626lp-pkcs11-helper-1.25.1/lib
patching script interpreter paths in /nix/store/1r95880xb2x2z1yj53zavq9vr35626lp-pkcs11-helper-1.25.1
checking for references to /build in /nix/store/1r95880xb2x2z1yj53zavq9vr35626lp-pkcs11-helper-1.25.1...
```

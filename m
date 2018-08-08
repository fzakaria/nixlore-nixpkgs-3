From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.24 -> 1.25
Date: Wed, 08 Aug 2018 18:24:30 +0000
Message-ID: <44727.c411504722@nixpkgs.nixlore.dev>
In-Reply-To: <44727@nixpkgs.nixlore.dev>
References: <44727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44727#issuecomment-411504722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44727&attempt_id=29e1bf90-7959-4e88-8049-d3e242eafc58)

Attempted: pkcs11helper

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s9zs7i8lgp2pwx5q3pkl1fvy1kfhrbd7-pkcs11-helper-1.25
shrinking /nix/store/s9zs7i8lgp2pwx5q3pkl1fvy1kfhrbd7-pkcs11-helper-1.25/lib/libpkcs11-helper.so.1.0.0
gzipping man pages under /nix/store/s9zs7i8lgp2pwx5q3pkl1fvy1kfhrbd7-pkcs11-helper-1.25/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s9zs7i8lgp2pwx5q3pkl1fvy1kfhrbd7-pkcs11-helper-1.25/lib
patching script interpreter paths in /nix/store/s9zs7i8lgp2pwx5q3pkl1fvy1kfhrbd7-pkcs11-helper-1.25
checking for references to /build in /nix/store/s9zs7i8lgp2pwx5q3pkl1fvy1kfhrbd7-pkcs11-helper-1.25...
```

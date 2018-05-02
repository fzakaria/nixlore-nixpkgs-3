From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.5.3 -> 3.5.4
Date: Wed, 02 May 2018 21:29:18 +0000
Message-ID: <39885.c386127444@nixpkgs.nixlore.dev>
In-Reply-To: <39885@nixpkgs.nixlore.dev>
References: <39885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39885#issuecomment-386127444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39885&attempt_id=f28577c8-b6ec-4a91-b955-990591357730)

Attempted: libsass

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libsass-3.5.4'
make[1]: Leaving directory '/build/libsass-3.5.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xyyfnl8z6bsziqyibdk7am96h1dz8yiz-libsass-3.5.4
shrinking /nix/store/xyyfnl8z6bsziqyibdk7am96h1dz8yiz-libsass-3.5.4/lib/libsass.so.1.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xyyfnl8z6bsziqyibdk7am96h1dz8yiz-libsass-3.5.4/lib
patching script interpreter paths in /nix/store/xyyfnl8z6bsziqyibdk7am96h1dz8yiz-libsass-3.5.4
checking for references to /build in /nix/store/xyyfnl8z6bsziqyibdk7am96h1dz8yiz-libsass-3.5.4...
/nix/store/xyyfnl8z6bsziqyibdk7am96h1dz8yiz-libsass-3.5.4
```

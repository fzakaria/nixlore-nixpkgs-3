From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libxkbcommon:_0.7.2_=E2=86=92_0.8.0?=
Date: Wed, 14 Feb 2018 13:28:54 +0000
Message-ID: <34429.c365606892@nixpkgs.nixlore.dev>
In-Reply-To: <34429@nixpkgs.nixlore.dev>
References: <34429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34429#issuecomment-365606892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34429&attempt_id=115c5c82-866c-4b5e-a917-f006a232ec34)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y65lcichppa9x2yfg92zs7k30n5zvkdk-libxkbcommon-0.8.0-dev
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y65lcichppa9x2yfg92zs7k30n5zvkdk-libxkbcommon-0.8.0-dev/lib 
patching script interpreter paths in /nix/store/y65lcichppa9x2yfg92zs7k30n5zvkdk-libxkbcommon-0.8.0-dev
checking for references to /tmp/nix-build-libxkbcommon-0.8.0.drv-0 in /nix/store/y65lcichppa9x2yfg92zs7k30n5zvkdk-libxkbcommon-0.8.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/2lq09aks1a7k2q16j12y8r5xz3gjw469-libxkbcommon-0.8.0-doc
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/2lq09aks1a7k2q16j12y8r5xz3gjw469-libxkbcommon-0.8.0-doc
checking for references to /tmp/nix-build-libxkbcommon-0.8.0.drv-0 in /nix/store/2lq09aks1a7k2q16j12y8r5xz3gjw469-libxkbcommon-0.8.0-doc...
/nix/store/2qb4ckw5da6m12fif7r0kgrakbkylqdi-libxkbcommon-0.8.0
```

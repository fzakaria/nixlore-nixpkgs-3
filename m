From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.24.0 -> 1.31.0
Date: Fri, 09 Mar 2018 16:14:59 +0000
Message-ID: <36625.c371859210@nixpkgs.nixlore.dev>
In-Reply-To: <36625@nixpkgs.nixlore.dev>
References: <36625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36625#issuecomment-371859210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36625&attempt_id=ad11efe7-856c-4d51-a869-140aa3aa318f)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ci28kix6c82hvdq39lwf8f45sz7lnx3g-nghttp2-1.31.0-dev/lib 
patching script interpreter paths in /nix/store/ci28kix6c82hvdq39lwf8f45sz7lnx3g-nghttp2-1.31.0-dev
checking for references to /tmp/nix-build-nghttp2-1.31.0.drv-0 in /nix/store/ci28kix6c82hvdq39lwf8f45sz7lnx3g-nghttp2-1.31.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/gmm6zx46ng4fgcr2pha25zzxq1r9xgdg-nghttp2-1.31.0-lib
shrinking /nix/store/gmm6zx46ng4fgcr2pha25zzxq1r9xgdg-nghttp2-1.31.0-lib/lib/libnghttp2.so.14.16.0
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gmm6zx46ng4fgcr2pha25zzxq1r9xgdg-nghttp2-1.31.0-lib/lib 
patching script interpreter paths in /nix/store/gmm6zx46ng4fgcr2pha25zzxq1r9xgdg-nghttp2-1.31.0-lib
checking for references to /tmp/nix-build-nghttp2-1.31.0.drv-0 in /nix/store/gmm6zx46ng4fgcr2pha25zzxq1r9xgdg-nghttp2-1.31.0-lib...
/nix/store/62g6dpw7d234xxdrgmlzihyq06adrzrb-nghttp2-1.31.0-bin
```

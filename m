From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantailor-advanced: 1.0.15 -> 1.0.16
Date: Tue, 17 Jul 2018 23:28:46 +0000
Message-ID: <43653.c405760040@nixpkgs.nixlore.dev>
In-Reply-To: <43653@nixpkgs.nixlore.dev>
References: <43653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43653#issuecomment-405760040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43653&attempt_id=cfd98361-30f9-4134-a6ae-eb4a7345a138)

Attempted: scantailor-advanced

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1shi5dssprls2dymrnrwda0hx81r0ppx-scantailor-advanced-1.0.16
shrinking /nix/store/1shi5dssprls2dymrnrwda0hx81r0ppx-scantailor-advanced-1.0.16/bin/scantailor
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1shi5dssprls2dymrnrwda0hx81r0ppx-scantailor-advanced-1.0.16/bin
patching script interpreter paths in /nix/store/1shi5dssprls2dymrnrwda0hx81r0ppx-scantailor-advanced-1.0.16
checking for references to /build in /nix/store/1shi5dssprls2dymrnrwda0hx81r0ppx-scantailor-advanced-1.0.16...
postPatchMkspecs
postPatchMkspecs
/nix/store/1shi5dssprls2dymrnrwda0hx81r0ppx-scantailor-advanced-1.0.16
```

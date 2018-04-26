From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.5.2 -> 3.5.3
Date: Thu, 26 Apr 2018 11:03:39 +0000
Message-ID: <39539.c384599924@nixpkgs.nixlore.dev>
In-Reply-To: <39539@nixpkgs.nixlore.dev>
References: <39539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39539#issuecomment-384599924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39539&attempt_id=0c5e3389-2d4f-4de5-85b4-14e8be8a79fd)

Attempted: libsass

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libsass-3.5.3'
make[1]: Leaving directory '/build/libsass-3.5.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d8aqk0z5mml1ln33rzl30cn88qax9rvx-libsass-3.5.3
shrinking /nix/store/d8aqk0z5mml1ln33rzl30cn88qax9rvx-libsass-3.5.3/lib/libsass.so.1.0.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d8aqk0z5mml1ln33rzl30cn88qax9rvx-libsass-3.5.3/lib
patching script interpreter paths in /nix/store/d8aqk0z5mml1ln33rzl30cn88qax9rvx-libsass-3.5.3
checking for references to /build in /nix/store/d8aqk0z5mml1ln33rzl30cn88qax9rvx-libsass-3.5.3...
/nix/store/d8aqk0z5mml1ln33rzl30cn88qax9rvx-libsass-3.5.3
```

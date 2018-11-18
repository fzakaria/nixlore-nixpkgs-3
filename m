From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] trivial: random fixes
Date: Sun, 18 Nov 2018 09:33:40 +0000
Message-ID: <50491.c439679420@nixpkgs.nixlore.dev>
In-Reply-To: <50491@nixpkgs.nixlore.dev>
References: <50491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50491#issuecomment-439679420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50491&attempt_id=07663eda-dc0a-4915-b499-691ffe285f88)

Attempted: cmake_2_8, datefudge, mdf2iso, mr, vlc

Partial log (click to expand)
```
make[2]: Leaving directory '/build/mdf2iso-c6a5b58'
make[1]: Leaving directory '/build/mdf2iso-c6a5b58'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fddch6gc9fz6b3kydgfnlwhs3jd8ja09-mdf2iso-0.3.1
shrinking /nix/store/fddch6gc9fz6b3kydgfnlwhs3jd8ja09-mdf2iso-0.3.1/bin/mdf2iso
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fddch6gc9fz6b3kydgfnlwhs3jd8ja09-mdf2iso-0.3.1/bin
patching script interpreter paths in /nix/store/fddch6gc9fz6b3kydgfnlwhs3jd8ja09-mdf2iso-0.3.1
checking for references to /build in /nix/store/fddch6gc9fz6b3kydgfnlwhs3jd8ja09-mdf2iso-0.3.1...
error: build of '/nix/store/0pycw9m20kch8gi4m00b0z626956g4px-vlc-3.0.4.drv' failed
```

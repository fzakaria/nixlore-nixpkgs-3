From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcov: 34 -> 35
Date: Fri, 27 Apr 2018 20:40:59 +0000
Message-ID: <39624.c385088250@nixpkgs.nixlore.dev>
In-Reply-To: <39624@nixpkgs.nixlore.dev>
References: <39624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39624#issuecomment-385088250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39624&attempt_id=bef6642a-85c2-4158-8b38-1ddc55566d9f)

Attempted: kcov

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ci4rkshn97mnd911d3qi1p9gx53l7pzw-kcov-35
shrinking /nix/store/ci4rkshn97mnd911d3qi1p9gx53l7pzw-kcov-35/bin/kcov
shrinking /nix/store/ci4rkshn97mnd911d3qi1p9gx53l7pzw-kcov-35/bin/kcov-system-daemon
gzipping man pages under /nix/store/ci4rkshn97mnd911d3qi1p9gx53l7pzw-kcov-35/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ci4rkshn97mnd911d3qi1p9gx53l7pzw-kcov-35/bin
patching script interpreter paths in /nix/store/ci4rkshn97mnd911d3qi1p9gx53l7pzw-kcov-35
checking for references to /build in /nix/store/ci4rkshn97mnd911d3qi1p9gx53l7pzw-kcov-35...
/nix/store/ci4rkshn97mnd911d3qi1p9gx53l7pzw-kcov-35
```

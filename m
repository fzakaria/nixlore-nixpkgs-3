From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeld: 1.8.1 -> 1.8.2
Date: Thu, 17 May 2018 20:04:34 +0000
Message-ID: <40701.c389992207@nixpkgs.nixlore.dev>
In-Reply-To: <40701@nixpkgs.nixlore.dev>
References: <40701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40701#issuecomment-389992207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40701&attempt_id=1de7b5c9-1f20-44af-97f2-f75c1afdbf91)

Attempted: babeld

Partial log (click to expand)
```
cp -f babeld.man /nix/store/7vd417z6awqq3wyqjg3wzyq3868qfh5f-babeld-1.8.2/share/man/man8/babeld.8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7vd417z6awqq3wyqjg3wzyq3868qfh5f-babeld-1.8.2
shrinking /nix/store/7vd417z6awqq3wyqjg3wzyq3868qfh5f-babeld-1.8.2/bin/babeld
gzipping man pages under /nix/store/7vd417z6awqq3wyqjg3wzyq3868qfh5f-babeld-1.8.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7vd417z6awqq3wyqjg3wzyq3868qfh5f-babeld-1.8.2/bin
patching script interpreter paths in /nix/store/7vd417z6awqq3wyqjg3wzyq3868qfh5f-babeld-1.8.2
checking for references to /build in /nix/store/7vd417z6awqq3wyqjg3wzyq3868qfh5f-babeld-1.8.2...
/nix/store/7vd417z6awqq3wyqjg3wzyq3868qfh5f-babeld-1.8.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsv: 0.12.2 -> 0.13.0
Date: Sat, 12 May 2018 20:22:11 +0000
Message-ID: <40408.c388580522@nixpkgs.nixlore.dev>
In-Reply-To: <40408@nixpkgs.nixlore.dev>
References: <40408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40408#issuecomment-388580522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40408&attempt_id=759546f4-ae96-4ab1-8f68-e78e6b7b30c4)

Attempted: xsv

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/.fingerprint'
cp: -r not specified; omitting directory 'target/release/incremental'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6fa5d66xxdq0c5rqn34h82s1ry0sgr5r-xsv-0.13.0
shrinking /nix/store/6fa5d66xxdq0c5rqn34h82s1ry0sgr5r-xsv-0.13.0/bin/xsv
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6fa5d66xxdq0c5rqn34h82s1ry0sgr5r-xsv-0.13.0/bin
patching script interpreter paths in /nix/store/6fa5d66xxdq0c5rqn34h82s1ry0sgr5r-xsv-0.13.0
checking for references to /build in /nix/store/6fa5d66xxdq0c5rqn34h82s1ry0sgr5r-xsv-0.13.0...
/nix/store/6fa5d66xxdq0c5rqn34h82s1ry0sgr5r-xsv-0.13.0
```

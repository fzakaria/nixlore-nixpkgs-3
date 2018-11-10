From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlyoom: 1.1 -> 1.2
Date: Sat, 10 Nov 2018 04:17:11 +0000
Message-ID: <50119.c437556923@nixpkgs.nixlore.dev>
In-Reply-To: <50119@nixpkgs.nixlore.dev>
References: <50119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50119#issuecomment-437556923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50119&attempt_id=7f592338-8c49-4dd6-bb4e-de0f9f3e8f91)

Attempted: earlyoom

Partial log (click to expand)
```
pandoc is not installed, skipping earlyoom.1 manpage generation
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2q0gxz8crsdxvm25ykpdyrv7vyzgi1rw-earlyoom-1.2
shrinking /nix/store/2q0gxz8crsdxvm25ykpdyrv7vyzgi1rw-earlyoom-1.2/bin/earlyoom
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2q0gxz8crsdxvm25ykpdyrv7vyzgi1rw-earlyoom-1.2/bin
patching script interpreter paths in /nix/store/2q0gxz8crsdxvm25ykpdyrv7vyzgi1rw-earlyoom-1.2
checking for references to /build in /nix/store/2q0gxz8crsdxvm25ykpdyrv7vyzgi1rw-earlyoom-1.2...
/nix/store/2q0gxz8crsdxvm25ykpdyrv7vyzgi1rw-earlyoom-1.2
```

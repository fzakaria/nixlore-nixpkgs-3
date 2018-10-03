From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fswatch: 1.12.0 -> 1.13.0
Date: Wed, 03 Oct 2018 20:09:55 +0000
Message-ID: <47800.c426783117@nixpkgs.nixlore.dev>
In-Reply-To: <47800@nixpkgs.nixlore.dev>
References: <47800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47800#issuecomment-426783117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47800&attempt_id=a93d07bc-0b0d-45f8-abb3-d31d3ba84e9e)

Attempted: fswatch

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s60ma5vb2qa7gycmng2khyab8d4j5372-fswatch-1.13.0
shrinking /nix/store/s60ma5vb2qa7gycmng2khyab8d4j5372-fswatch-1.13.0/lib/libfswatch.so.11.0.0
shrinking /nix/store/s60ma5vb2qa7gycmng2khyab8d4j5372-fswatch-1.13.0/bin/fswatch
gzipping man pages under /nix/store/s60ma5vb2qa7gycmng2khyab8d4j5372-fswatch-1.13.0/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s60ma5vb2qa7gycmng2khyab8d4j5372-fswatch-1.13.0/lib  /nix/store/s60ma5vb2qa7gycmng2khyab8d4j5372-fswatch-1.13.0/bin
patching script interpreter paths in /nix/store/s60ma5vb2qa7gycmng2khyab8d4j5372-fswatch-1.13.0
checking for references to /build in /nix/store/s60ma5vb2qa7gycmng2khyab8d4j5372-fswatch-1.13.0...
/nix/store/s60ma5vb2qa7gycmng2khyab8d4j5372-fswatch-1.13.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhwaveedit: 1.4.23 -> 1.4.24
Date: Wed, 03 Oct 2018 21:03:42 +0000
Message-ID: <47808.c426802306@nixpkgs.nixlore.dev>
In-Reply-To: <47808@nixpkgs.nixlore.dev>
References: <47808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47808#issuecomment-426802306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47808&attempt_id=c93f7506-0fd0-4513-9d32-39955de611a9)

Attempted: mhwaveedit

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j6af2pn8kl2wg3kdw870dwjgsxazi3fh-mhwaveedit-1.4.24
shrinking /nix/store/j6af2pn8kl2wg3kdw870dwjgsxazi3fh-mhwaveedit-1.4.24/bin/.mhwaveedit-wrapped
gzipping man pages under /nix/store/j6af2pn8kl2wg3kdw870dwjgsxazi3fh-mhwaveedit-1.4.24/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j6af2pn8kl2wg3kdw870dwjgsxazi3fh-mhwaveedit-1.4.24/bin
patching script interpreter paths in /nix/store/j6af2pn8kl2wg3kdw870dwjgsxazi3fh-mhwaveedit-1.4.24
checking for references to /build in /nix/store/j6af2pn8kl2wg3kdw870dwjgsxazi3fh-mhwaveedit-1.4.24...
/nix/store/j6af2pn8kl2wg3kdw870dwjgsxazi3fh-mhwaveedit-1.4.24
```

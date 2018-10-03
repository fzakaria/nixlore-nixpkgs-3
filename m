From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoshimi: 1.5.8.2 -> 1.5.9
Date: Wed, 03 Oct 2018 07:25:38 +0000
Message-ID: <47706.c426537629@nixpkgs.nixlore.dev>
In-Reply-To: <47706@nixpkgs.nixlore.dev>
References: <47706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47706#issuecomment-426537629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47706&attempt_id=3cfe29e4-629a-402a-b549-7ed5f9252039)

Attempted: yoshimi

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k7cjh52nbd3qz2i3qj6lpkbrw70k014r-yoshimi-1.5.9
shrinking /nix/store/k7cjh52nbd3qz2i3qj6lpkbrw70k014r-yoshimi-1.5.9/lib/lv2/yoshimi.lv2/yoshimi_lv2.so
shrinking /nix/store/k7cjh52nbd3qz2i3qj6lpkbrw70k014r-yoshimi-1.5.9/bin/yoshimi
gzipping man pages under /nix/store/k7cjh52nbd3qz2i3qj6lpkbrw70k014r-yoshimi-1.5.9/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k7cjh52nbd3qz2i3qj6lpkbrw70k014r-yoshimi-1.5.9/lib  /nix/store/k7cjh52nbd3qz2i3qj6lpkbrw70k014r-yoshimi-1.5.9/bin
patching script interpreter paths in /nix/store/k7cjh52nbd3qz2i3qj6lpkbrw70k014r-yoshimi-1.5.9
checking for references to /build in /nix/store/k7cjh52nbd3qz2i3qj6lpkbrw70k014r-yoshimi-1.5.9...
```

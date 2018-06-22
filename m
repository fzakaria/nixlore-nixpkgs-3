From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellarium: 0.16.1 -> 0.18.0
Date: Fri, 22 Jun 2018 00:58:31 +0000
Message-ID: <42357.c399288118@nixpkgs.nixlore.dev>
In-Reply-To: <42357@nixpkgs.nixlore.dev>
References: <42357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42357#issuecomment-399288118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42357&attempt_id=ee6ae28a-9418-4240-a526-3429c9be45ef)

Attempted: stellarium

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p2x06k02qk91nflpbk4vj5gzgbwnx02n-stellarium-0.18.0
shrinking /nix/store/p2x06k02qk91nflpbk4vj5gzgbwnx02n-stellarium-0.18.0/bin/.stellarium-wrapped
gzipping man pages under /nix/store/p2x06k02qk91nflpbk4vj5gzgbwnx02n-stellarium-0.18.0/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p2x06k02qk91nflpbk4vj5gzgbwnx02n-stellarium-0.18.0/bin
patching script interpreter paths in /nix/store/p2x06k02qk91nflpbk4vj5gzgbwnx02n-stellarium-0.18.0
checking for references to /build in /nix/store/p2x06k02qk91nflpbk4vj5gzgbwnx02n-stellarium-0.18.0...
postPatchMkspecs
```

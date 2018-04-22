From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: 3.3.13 -> 3.3.14
Date: Sun, 22 Apr 2018 18:01:00 +0000
Message-ID: <39337.c383400211@nixpkgs.nixlore.dev>
In-Reply-To: <39337@nixpkgs.nixlore.dev>
References: <39337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39337#issuecomment-383400211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39337&attempt_id=aa307f8b-2b5a-42f3-b416-e1edb1c930b4)

Attempted: procps-ng

Partial log (click to expand)
```
shrinking /nix/store/ksq96h04674szi22lzifhhxm3i62snsb-procps-3.3.14/bin/free
shrinking /nix/store/ksq96h04674szi22lzifhhxm3i62snsb-procps-3.3.14/bin/ps
shrinking /nix/store/ksq96h04674szi22lzifhhxm3i62snsb-procps-3.3.14/lib/libprocps.so.6.1.0
gzipping man pages under /nix/store/ksq96h04674szi22lzifhhxm3i62snsb-procps-3.3.14/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ksq96h04674szi22lzifhhxm3i62snsb-procps-3.3.14/lib  /nix/store/ksq96h04674szi22lzifhhxm3i62snsb-procps-3.3.14/bin  /nix/store/ksq96h04674szi22lzifhhxm3i62snsb-procps-3.3.14/sbin
patching script interpreter paths in /nix/store/ksq96h04674szi22lzifhhxm3i62snsb-procps-3.3.14
checking for references to /build in /nix/store/ksq96h04674szi22lzifhhxm3i62snsb-procps-3.3.14...
moving /nix/store/ksq96h04674szi22lzifhhxm3i62snsb-procps-3.3.14/sbin/* to /nix/store/ksq96h04674szi22lzifhhxm3i62snsb-procps-3.3.14/bin
/nix/store/ksq96h04674szi22lzifhhxm3i62snsb-procps-3.3.14
```

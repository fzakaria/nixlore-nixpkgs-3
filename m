From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich2: cleanup derivation, rename to mpich
Date: Mon, 06 Aug 2018 14:57:25 +0000
Message-ID: <44555.c410737305@nixpkgs.nixlore.dev>
In-Reply-To: <44555@nixpkgs.nixlore.dev>
References: <44555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44555#issuecomment-410737305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44555&attempt_id=979ca53c-d466-45f5-a749-093c1a16f91e)

Attempted: mpich

Partial log (click to expand)
```
shrinking /nix/store/2w3v60scdg70p3h3qr683vwgff7c0qbr-mpich-3.2.1/bin/hydra_persist
shrinking /nix/store/2w3v60scdg70p3h3qr683vwgff7c0qbr-mpich-3.2.1/lib/libmpicxx.so.12.1.1
shrinking /nix/store/2w3v60scdg70p3h3qr683vwgff7c0qbr-mpich-3.2.1/lib/libmpifort.so.12.1.1
shrinking /nix/store/2w3v60scdg70p3h3qr683vwgff7c0qbr-mpich-3.2.1/lib/libmpi.so.12.1.1
gzipping man pages under /nix/store/2w3v60scdg70p3h3qr683vwgff7c0qbr-mpich-3.2.1/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2w3v60scdg70p3h3qr683vwgff7c0qbr-mpich-3.2.1/lib  /nix/store/2w3v60scdg70p3h3qr683vwgff7c0qbr-mpich-3.2.1/bin
patching script interpreter paths in /nix/store/2w3v60scdg70p3h3qr683vwgff7c0qbr-mpich-3.2.1
checking for references to /build in /nix/store/2w3v60scdg70p3h3qr683vwgff7c0qbr-mpich-3.2.1...
/nix/store/2w3v60scdg70p3h3qr683vwgff7c0qbr-mpich-3.2.1
```

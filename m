From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: 0.9.1 -> 0.9.2
Date: Mon, 14 May 2018 02:52:47 +0000
Message-ID: <40468.c388682773@nixpkgs.nixlore.dev>
In-Reply-To: <40468@nixpkgs.nixlore.dev>
References: <40468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40468#issuecomment-388682773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40468&attempt_id=41e373ed-9b3f-440d-ad20-49c5852f60f9)

Attempted: timescaledb

Partial log (click to expand)
```
-- Installing: /nix/store/m28fll152hk6ik9fiz2jy66qccjxklq3-timescaledb-0.9.2/lib/timescaledb.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m28fll152hk6ik9fiz2jy66qccjxklq3-timescaledb-0.9.2
shrinking /nix/store/m28fll152hk6ik9fiz2jy66qccjxklq3-timescaledb-0.9.2/lib/timescaledb-0.9.2.so
shrinking /nix/store/m28fll152hk6ik9fiz2jy66qccjxklq3-timescaledb-0.9.2/lib/timescaledb.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m28fll152hk6ik9fiz2jy66qccjxklq3-timescaledb-0.9.2/lib
patching script interpreter paths in /nix/store/m28fll152hk6ik9fiz2jy66qccjxklq3-timescaledb-0.9.2
checking for references to /build in /nix/store/m28fll152hk6ik9fiz2jy66qccjxklq3-timescaledb-0.9.2...
/nix/store/m28fll152hk6ik9fiz2jy66qccjxklq3-timescaledb-0.9.2
```

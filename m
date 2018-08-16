From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: 0.10.1 -> 0.11.0
Date: Thu, 16 Aug 2018 18:51:14 +0000
Message-ID: <45132.c413648217@nixpkgs.nixlore.dev>
In-Reply-To: <45132@nixpkgs.nixlore.dev>
References: <45132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45132#issuecomment-413648217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45132&attempt_id=72bbafb5-dd0c-4d8a-9ba1-c3843cfa7ff7)

Attempted: timescaledb

Partial log (click to expand)
```
-- Installing: /nix/store/ibj98xxan8pkfq4r2k2sdwxxa4x00304-timescaledb-0.11.0/lib/timescaledb.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ibj98xxan8pkfq4r2k2sdwxxa4x00304-timescaledb-0.11.0
shrinking /nix/store/ibj98xxan8pkfq4r2k2sdwxxa4x00304-timescaledb-0.11.0/lib/timescaledb.so
shrinking /nix/store/ibj98xxan8pkfq4r2k2sdwxxa4x00304-timescaledb-0.11.0/lib/timescaledb-0.11.0.so
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ibj98xxan8pkfq4r2k2sdwxxa4x00304-timescaledb-0.11.0/lib  /nix/store/ibj98xxan8pkfq4r2k2sdwxxa4x00304-timescaledb-0.11.0/bin
patching script interpreter paths in /nix/store/ibj98xxan8pkfq4r2k2sdwxxa4x00304-timescaledb-0.11.0
checking for references to /build in /nix/store/ibj98xxan8pkfq4r2k2sdwxxa4x00304-timescaledb-0.11.0...
/nix/store/ibj98xxan8pkfq4r2k2sdwxxa4x00304-timescaledb-0.11.0
```

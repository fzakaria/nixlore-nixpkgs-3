From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m17n_db: 1.7.0 -> 1.8.0
Date: Wed, 21 Mar 2018 01:27:10 +0000
Message-ID: <37506.c374810909@nixpkgs.nixlore.dev>
In-Reply-To: <37506@nixpkgs.nixlore.dev>
References: <37506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37506#issuecomment-374810909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37506&attempt_id=3aa5630f-9687-41f3-ad4f-a9fb6ed7c064)

Attempted: m17n_db

Partial log (click to expand)
```
make[1]: Leaving directory '/build/m17n-db-1.8.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l9vsx891cc7hrp4gic87djcmbfi3dg1a-m17n-db-1.8.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9vsx891cc7hrp4gic87djcmbfi3dg1a-m17n-db-1.8.0/bin
patching script interpreter paths in /nix/store/l9vsx891cc7hrp4gic87djcmbfi3dg1a-m17n-db-1.8.0
/nix/store/l9vsx891cc7hrp4gic87djcmbfi3dg1a-m17n-db-1.8.0/bin/m17n-db: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/l9vsx891cc7hrp4gic87djcmbfi3dg1a-m17n-db-1.8.0/share/m17n/scripts/tbl2mim.awk: interpreter directive changed from "/usr/bin/gawk -f" to "/nix/store/hdpv6al52bz14mf8ffnjkp62f8haq3vd-gawk-4.2.1/bin/gawk -f"
checking for references to /build in /nix/store/l9vsx891cc7hrp4gic87djcmbfi3dg1a-m17n-db-1.8.0...
/nix/store/l9vsx891cc7hrp4gic87djcmbfi3dg1a-m17n-db-1.8.0
```

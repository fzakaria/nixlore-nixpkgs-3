From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxscale: init at 2.1.17
Date: Sun, 10 Jun 2018 19:05:31 +0000
Message-ID: <33835.c396073396@nixpkgs.nixlore.dev>
In-Reply-To: <33835@nixpkgs.nixlore.dev>
References: <33835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33835#issuecomment-396073396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33835&attempt_id=8fe0922e-3134-4ecc-a6c1-59f66178bde0)

Attempted: maxscale

Partial log (click to expand)
```
config.status: creating config.h
config.status: executing libtool commands
[ 92%] Performing build step for 'maxscale_sqlite'
make[3]: warning: jobserver unavailable: using -j1.  Add '+' to parent make rule.
[ 92%] No install step for 'maxscale_sqlite'
[ 92%] Completed 'maxscale_sqlite'
[ 92%] Built target maxscale_sqlite
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/m8hk3z3s15rbpgr5rxs895sadw543mfc-maxscale-2.1.16.drv' failed with exit code 2
error: build of '/nix/store/m8hk3z3s15rbpgr5rxs895sadw543mfc-maxscale-2.1.16.drv' failed
```

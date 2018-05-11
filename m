From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxscale: init at 2.1.17
Date: Fri, 11 May 2018 12:51:57 +0000
Message-ID: <33835.c388354448@nixpkgs.nixlore.dev>
In-Reply-To: <33835@nixpkgs.nixlore.dev>
References: <33835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33835#issuecomment-388354448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33835&attempt_id=9e927e9d-9d4a-4ea4-ac1a-3f163fc14055)

Attempted: maxscale

Partial log (click to expand)
```
config.status: creating config.h
config.status: executing libtool commands
[ 91%] Performing build step for 'maxscale_sqlite'
make[3]: warning: jobserver unavailable: using -j1.  Add '+' to parent make rule.
[ 91%] No install step for 'maxscale_sqlite'
[ 91%] Completed 'maxscale_sqlite'
[ 91%] Built target maxscale_sqlite
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/y0v1jzy7hv5snbc7advzd15ifmwsg4r7-maxscale-2.1.14.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/y0v1jzy7hv5snbc7advzd15ifmwsg4r7-maxscale-2.1.14.drv' failed
```

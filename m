From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxscale: init at 2.1.17
Date: Fri, 11 May 2018 15:24:13 +0000
Message-ID: <33835.c388397005@nixpkgs.nixlore.dev>
In-Reply-To: <33835@nixpkgs.nixlore.dev>
References: <33835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33835#issuecomment-388397005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33835&attempt_id=c1616725-824d-48dd-a7ce-c50f331ec4ae)

Attempted: maxscale

Partial log (click to expand)
```
config.status: creating config.h
config.status: executing libtool commands
[ 48%] Performing build step for 'maxscale_sqlite'
make[3]: warning: jobserver unavailable: using -j1.  Add '+' to parent make rule.
[ 48%] No install step for 'maxscale_sqlite'
[ 48%] Completed 'maxscale_sqlite'
[ 48%] Built target maxscale_sqlite
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/c9w3k14wmsamdnysmh7s4xnnagfwnxhg-maxscale-2.1.16.drv' failed with exit code 2
error: build of '/nix/store/c9w3k14wmsamdnysmh7s4xnnagfwnxhg-maxscale-2.1.16.drv' failed
```

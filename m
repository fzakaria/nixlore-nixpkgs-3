From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxscale: init at 2.1.17
Date: Fri, 11 May 2018 12:50:42 +0000
Message-ID: <33835.c388354168@nixpkgs.nixlore.dev>
In-Reply-To: <33835@nixpkgs.nixlore.dev>
References: <33835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33835#issuecomment-388354168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33835&attempt_id=9c238566-0649-4ea1-abe8-a3a6c0cfaa22)

Attempted: maxscale

Partial log (click to expand)
```
config.status: creating config.h
config.status: executing libtool commands
[ 44%] Performing build step for 'maxscale_sqlite'
make[3]: warning: jobserver unavailable: using -j1.  Add '+' to parent make rule.
[ 44%] No install step for 'maxscale_sqlite'
[ 44%] Completed 'maxscale_sqlite'
[ 44%] Built target maxscale_sqlite
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/v3plhw3yjgwm38l64r6f6fgypg2qrbcj-maxscale-2.1.14.drv' failed with exit code 2
error: build of '/nix/store/v3plhw3yjgwm38l64r6f6fgypg2qrbcj-maxscale-2.1.14.drv' failed
```

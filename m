From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.6.1 -> 3.6.2
Date: Sat, 07 Apr 2018 18:29:46 +0000
Message-ID: <38565.c379489699@nixpkgs.nixlore.dev>
In-Reply-To: <38565@nixpkgs.nixlore.dev>
References: <38565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38565#issuecomment-379489699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38565&attempt_id=1bf32617-fb7a-4793-8337-89b164d76e0e)

Attempted: geos

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/17821mvnx0ilvicbzxvli6jq58fg7yy6-geos-3.6.2
shrinking /nix
/store/17821mvnx0ilvicbzxvli6jq58fg7yy6-geos-3.6.2/lib/libgeos_c.so.1.10.2
shrinking /nix/store/17821mvnx0ilvicbzxvli6jq58fg7yy6-geos-3.6.2/lib/libgeos-3.6.2.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/17821mvnx0ilvicbzxvli6jq58fg7yy6-geos-3.6.2/lib  /nix/store/17821mvnx0ilvicbzxvli6jq58fg7yy6-geos-3.6.2/bin 
patching script interpreter paths in /nix/store/17821mvnx0ilvicbzxvli6jq58fg7yy6-geos-3.6.2
/nix/store/17821mvnx0ilvicbzxvli6jq58fg7yy6-geos-3.6.2/bin/geos-config: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-geos-3.6.2.drv-0 in /nix/store/17821mvnx0ilvicbzxvli6jq58fg7yy6-geos-3.6.2...
```

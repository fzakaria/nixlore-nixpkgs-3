From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth: 1.14.4 -> 1.14.5
Date: Thu, 20 Sep 2018 07:27:39 +0000
Message-ID: <46935.c423071178@nixpkgs.nixlore.dev>
In-Reply-To: <46935@nixpkgs.nixlore.dev>
References: <46935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46935#issuecomment-423071178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46935&attempt_id=21080074-80c1-4d7a-9381-16f6ec85648c)

Attempted: wesnoth

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zpya5pf5c1di1iilya34pjvs1f9aqb4n-wesnoth-1.14.5
shrinking /nix/store/zpya5pf5c1di1iilya34pjvs1f9aqb4n-wesnoth-1.14.5/bin/wesnothd
shrinking /nix/store/zpya5pf5c1di1iilya34pjvs1f9aqb4n-wesnoth-1.14.5/bin/wesnoth
gzipping man pages under /nix/store/zpya5pf5c1di1iilya34pjvs1f9aqb4n-wesnoth-1.14.5/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zpya5pf5c1di1iilya34pjvs1f9aqb4n-wesnoth-1.14.5/bin
patching script interpreter paths in /nix/store/zpya5pf5c1di1iilya34pjvs1f9aqb4n-wesnoth-1.14.5
/nix/store/zpya5pf5c1di1iilya34pjvs1f9aqb4n-wesnoth-1.14.5/share/wesnoth/data/tools/unit_tree/update-wmlunits: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/zpya5pf5c1di1iilya34pjvs1f9aqb4n-wesnoth-1.14.5...
/nix/store/zpya5pf5c1di1iilya34pjvs1f9aqb4n-wesnoth-1.14.5
```

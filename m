From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurialFull: 4.5.2 -> 4.6.2
Date: Sat, 21 Jul 2018 22:32:42 +0000
Message-ID: <43929.c406827602@nixpkgs.nixlore.dev>
In-Reply-To: <43929@nixpkgs.nixlore.dev>
References: <43929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43929#issuecomment-406827602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43929&attempt_id=a656c0ec-f21f-40cf-ad75-1bfac855e618)

Attempted: mercurialFull

Partial log (click to expand)
```
shrinking /nix/store/h8a846jvblpsa7fga8kdw26lwk8b3qjb-mercurial-4.6.2/lib/python2.7/site-packages/mercurial/zstd.so
shrinking /nix/store/h8a846jvblpsa7fga8kdw26lwk8b3qjb-mercurial-4.6.2/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/h8a846jvblpsa7fga8kdw26lwk8b3qjb-mercurial-4.6.2/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h8a846jvblpsa7fga8kdw26lwk8b3qjb-mercurial-4.6.2/lib  /nix/store/h8a846jvblpsa7fga8kdw26lwk8b3qjb-mercurial-4.6.2/bin
patching script interpreter paths in /nix/store/h8a846jvblpsa7fga8kdw26lwk8b3qjb-mercurial-4.6.2
/nix/store/h8a846jvblpsa7fga8kdw26lwk8b3qjb-mercurial-4.6.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/0bxsz2pw8n2f11lwwxwwbb8cdzaw2l9j-python-2.7.15/bin/python"
checking for references to /build in /nix/store/h8a846jvblpsa7fga8kdw26lwk8b3qjb-mercurial-4.6.2...
wrapping `/nix/store/h8a846jvblpsa7fga8kdw26lwk8b3qjb-mercurial-4.6.2/bin/.hg-wrapped'...
/nix/store/h8a846jvblpsa7fga8kdw26lwk8b3qjb-mercurial-4.6.2
```

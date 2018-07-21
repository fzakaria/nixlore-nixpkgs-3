From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurialFull: 4.5.2 -> 4.6.2
Date: Sat, 21 Jul 2018 23:06:42 +0000
Message-ID: <43929.c406829019@nixpkgs.nixlore.dev>
In-Reply-To: <43929@nixpkgs.nixlore.dev>
References: <43929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43929#issuecomment-406829019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43929&attempt_id=57b0df83-d3a8-49dd-8c51-b8353e6ee92c)

Attempted: mercurialFull

Partial log (click to expand)
```
install: creating directory '/nix/store/vlakzxp87kw2c1lp4y7jhlyc5d0y6n1g-mercurial-4.6.2/share/bash-completion/completions'
'contrib/bash_completion' -> '/nix/store/vlakzxp87kw2c1lp4y7jhlyc5d0y6n1g-mercurial-4.6.2/share/bash-completion/completions/mercurial'
post-installation fixup
gzipping man pages under /nix/store/vlakzxp87kw2c1lp4y7jhlyc5d0y6n1g-mercurial-4.6.2/share/man/
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vlakzxp87kw2c1lp4y7jhlyc5d0y6n1g-mercurial-4.6.2/lib  /nix/store/vlakzxp87kw2c1lp4y7jhlyc5d0y6n1g-mercurial-4.6.2/bin
patching script interpreter paths in /nix/store/vlakzxp87kw2c1lp4y7jhlyc5d0y6n1g-mercurial-4.6.2
/nix/store/vlakzxp87kw2c1lp4y7jhlyc5d0y6n1g-mercurial-4.6.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/rr41xvzb7jsvbzh35waxmzhj2bbipgad-python-2.7.15/bin/python"
wrapping `/nix/store/vlakzxp87kw2c1lp4y7jhlyc5d0y6n1g-mercurial-4.6.2/bin/.hg-wrapped'...
/nix/store/vlakzxp87kw2c1lp4y7jhlyc5d0y6n1g-mercurial-4.6.2
```

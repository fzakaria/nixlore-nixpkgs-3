From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket-minimal: fix hash
Date: Sun, 02 Sep 2018 20:00:10 +0000
Message-ID: <45952.c417955979@nixpkgs.nixlore.dev>
In-Reply-To: <45952@nixpkgs.nixlore.dev>
References: <45952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45952#issuecomment-417955979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45952&attempt_id=55f92b88-ff54-44e1-9fb6-e16afcadd654)

Attempted: racket-minimal

Partial log (click to expand)
```
shrinking /nix/store/lhkzwfrdwhjcq2mck85r0m642nh9whzf-racket-minimal-7.0/lib/racket/starter
shrinking /nix/store/lhkzwfrdwhjcq2mck85r0m642nh9whzf-racket-minimal-7.0/bin/.racket-wrapped
gzipping man pages under /nix/store/lhkzwfrdwhjcq2mck85r0m642nh9whzf-racket-minimal-7.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lhkzwfrdwhjcq2mck85r0m642nh9whzf-racket-minimal-7.0/lib  /nix/store/lhkzwfrdwhjcq2mck85r0m642nh9whzf-racket-minimal-7.0/bin
patching script interpreter paths in /nix/store/lhkzwfrdwhjcq2mck85r0m642nh9whzf-racket-minimal-7.0
/nix/store/lhkzwfrdwhjcq2mck85r0m642nh9whzf-racket-minimal-7.0/bin/.raco-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lhkzwfrdwhjcq2mck85r0m642nh9whzf-racket-minimal-7.0...
wrong ELF type
/nix/store/lhkzwfrdwhjcq2mck85r0m642nh9whzf-racket-minimal-7.0
```

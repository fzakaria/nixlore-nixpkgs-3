From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translate-shell: 0.9.6.6 -> 0.9.6.7, fix packaging
Date: Sun, 25 Mar 2018 11:57:42 +0000
Message-ID: <37742.c375964879@nixpkgs.nixlore.dev>
In-Reply-To: <37742@nixpkgs.nixlore.dev>
References: <37742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37742#issuecomment-375964879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37742&attempt_id=95904cb2-2461-455b-a18c-b714524dd969)

Attempted: translate-shell

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash PREFIX=\$\(out\)
[37m[OK] Task [1mbuild[22m completed.[0m
[OK] translate-shell installed.
post-installation fixup
gzipping man pages under /nix/store/h7p0lsivdsw4wki9lkyyynajrpxzi8sc-translate-shell-0.9.6.7/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h7p0lsivdsw4wki9lkyyynajrpxzi8sc-translate-shell-0.9.6.7/bin
patching script interpreter paths in /nix/store/h7p0lsivdsw4wki9lkyyynajrpxzi8sc-translate-shell-0.9.6.7
/nix/store/h7p0lsivdsw4wki9lkyyynajrpxzi8sc-translate-shell-0.9.6.7/bin/.trans-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/h7p0lsivdsw4wki9lkyyynajrpxzi8sc-translate-shell-0.9.6.7
```

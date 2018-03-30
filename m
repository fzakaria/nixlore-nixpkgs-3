From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.spyder: 3.2.7 -> 3.2.8
Date: Fri, 30 Mar 2018 17:51:34 +0000
Message-ID: <38138.c377581719@nixpkgs.nixlore.dev>
In-Reply-To: <38138@nixpkgs.nixlore.dev>
References: <38138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38138#issuecomment-377581719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38138&attempt_id=5250b30c-016b-44e5-9bfd-d178fb74d522)

Attempted: python27Packages.spyder

Partial log (click to expand)
```
/build/spyder-3.2.8
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q075j1pw2p0j7wldlcq0mx2kj018fgn4-spyder-3.2.8
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q075j1pw2p0j7wldlcq0mx2kj018fgn4-spyder-3.2.8/lib  /nix/store/q075j1pw2p0j7wldlcq0mx2kj018fgn4-spyder-3.2.8/bin
patching script interpreter paths in /nix/store/q075j1pw2p0j7wldlcq0mx2kj018fgn4-spyder-3.2.8
checking for references to /build in /nix/store/q075j1pw2p0j7wldlcq0mx2kj018fgn4-spyder-3.2.8...
wrapping `/nix/store/q075j1pw2p0j7wldlcq0mx2kj018fgn4-spyder-3.2.8/bin/spyder'...
postPatchMkspecs
```

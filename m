From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: 0.3.2 -> 0.3.95
Date: Sat, 18 Aug 2018 01:16:04 +0000
Message-ID: <43754.c414022009@nixpkgs.nixlore.dev>
In-Reply-To: <43754@nixpkgs.nixlore.dev>
References: <43754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43754#issuecomment-414022009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43754&attempt_id=01dcc6e3-43d0-4e20-bf3a-538c9f2047d8)

Attempted: lensfun

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p4q0wi3lb03cankslrhgkswnmr9j6i9j-lensfun-0.3.95
shrinking /nix/store/p4q0wi3lb03cankslrhgkswnmr9j6i9j-lensfun-0.3.95/lib/liblensfun.so.0.3.95
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p4q0wi3lb03cankslrhgkswnmr9j6i9j-lensfun-0.3.95/lib  /nix/store/p4q0wi3lb03cankslrhgkswnmr9j6i9j-lensfun-0.3.95/bin
patching script interpreter paths in /nix/store/p4q0wi3lb03cankslrhgkswnmr9j6i9j-lensfun-0.3.95
/nix/store/p4q0wi3lb03cankslrhgkswnmr9j6i9j-lensfun-0.3.95/bin/g-lensfun-update-data: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/p4q0wi3lb03cankslrhgkswnmr9j6i9j-lensfun-0.3.95...
/nix/store/p4q0wi3lb03cankslrhgkswnmr9j6i9j-lensfun-0.3.95
```

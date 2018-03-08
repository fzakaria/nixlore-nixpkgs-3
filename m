From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] focuswriter: 1.6.8 -> 1.6.10
Date: Thu, 08 Mar 2018 14:57:34 +0000
Message-ID: <36519.c371511425@nixpkgs.nixlore.dev>
In-Reply-To: <36519@nixpkgs.nixlore.dev>
References: <36519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36519#issuecomment-371511425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36519&attempt_id=010188c4-ed84-4000-a493-f582a49cb9ff)

Partial log (click to expand)
```
unpacking sources
unpacking source archive /nix/store/wq059995bhrpc0bf9i1hix1w4fkxji3i-focuswriter-1.6.10-src.tar.bz2
source root is focuswriter-1.6.10
setting SOURCE_DATE_EPOCH to timestamp 1519218535 of file focuswriter-1.6.10/ChangeLog
patching sources
configuring
Info: creating stash file /private/tmp/nix-build-focuswriter-1.6.10.drv-0/focuswriter-1.6.10/.qmake.stash
Project ERROR: Unknown module(s) in QT: macextras
builder for '/nix/store/s4vxk7y0c511mxm71lhcvl5c770f3i1p-focuswriter-1.6.10.drv' failed with exit code 3
error: build of '/nix/store/s4vxk7y0c511mxm71lhcvl5c770f3i1p-focuswriter-1.6.10.drv' failed
```

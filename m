From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: upstream fixes for musl
Date: Mon, 24 Sep 2018 15:43:03 +0000
Message-ID: <47275.c424022104@nixpkgs.nixlore.dev>
In-Reply-To: <47275@nixpkgs.nixlore.dev>
References: <47275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47275#issuecomment-424022104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47275&attempt_id=67b72f34-3597-458a-b875-dbf248865767)

Attempted: iputils

Partial log (click to expand)
```
shrinking /nix/store/j0kdmnjb2aflvgspxss8887kf3np8b46-iputils-20180629/bin/ping
shrinking /nix/store/j0kdmnjb2aflvgspxss8887kf3np8b46-iputils-20180629/bin/clockdiff
shrinking /nix/store/j0kdmnjb2aflvgspxss8887kf3np8b46-iputils-20180629/bin/arping
gzipping man pages under /nix/store/j0kdmnjb2aflvgspxss8887kf3np8b46-iputils-20180629/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j0kdmnjb2aflvgspxss8887kf3np8b46-iputils-20180629/bin
patching script interpreter paths in /nix/store/j0kdmnjb2aflvgspxss8887kf3np8b46-iputils-20180629
/nix/store/j0kdmnjb2aflvgspxss8887kf3np8b46-iputils-20180629/bin/ipg: interpreter directive changed from " /bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/j0kdmnjb2aflvgspxss8887kf3np8b46-iputils-20180629...
/nix/store/j0kdmnjb2aflvgspxss8887kf3np8b46-iputils-20180629
```

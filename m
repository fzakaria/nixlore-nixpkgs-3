From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertop: split man page into "man" output
Date: Mon, 19 Feb 2018 11:28:06 +0000
Message-ID: <35172.c366662207@nixpkgs.nixlore.dev>
In-Reply-To: <35172@nixpkgs.nixlore.dev>
References: <35172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35172#issuecomment-366662207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35172&attempt_id=1b970935-af9e-4d9a-83e1-a8416e2670f7)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/4lr9psik3lkhksblb92nbmlscr23x9pq-powertop-2.9/sbin
patching script interpreter paths in /nix/store/4lr9psik3lkhksblb92nbmlscr23x9pq-powertop-2.9
checking for references to /build in /nix/store/4lr9psik3lkhksblb92nbmlscr23x9pq-powertop-2.9...
moving /nix/store/4lr9psik3lkhksblb92nbmlscr23x9pq-powertop-2.9/sbin/* to /nix/store/4lr9psik3lkhksblb92nbmlscr23x9pq-powertop-2.9/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/q456w6ajvd7c401kp4iqdkvin3gpdpxk-powertop-2.9-man
gzipping man pages under /nix/store/q456w6ajvd7c401kp4iqdkvin3gpdpxk-powertop-2.9-man/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/q456w6ajvd7c401kp4iqdkvin3gpdpxk-powertop-2.9-man
checking for references to /build in /nix/store/q456w6ajvd7c401kp4iqdkvin3gpdpxk-powertop-2.9-man...
/nix/store/4lr9psik3lkhksblb92nbmlscr23x9pq-powertop-2.9
```

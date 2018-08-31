From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catfish: 1.4.4 -> 1.4.6
Date: Fri, 31 Aug 2018 14:10:36 +0000
Message-ID: <45860.c417676359@nixpkgs.nixlore.dev>
In-Reply-To: <45860@nixpkgs.nixlore.dev>
References: <45860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45860#issuecomment-417676359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45860&attempt_id=cfc2f743-3544-437b-9e8e-c99aa422f6a6)

Attempted: catfish

Partial log (click to expand)
```
post-installation fixup
/nix/store/bh1zcvr0nlhdjs46fyfh8mm2p3n1c1gv-catfish-1.4.6
Wrapping program /nix/store/bh1zcvr0nlhdjs46fyfh8mm2p3n1c1gv-catfish-1.4.6/bin/catfish
shrinking RPATHs of ELF executables and libraries in /nix/store/bh1zcvr0nlhdjs46fyfh8mm2p3n1c1gv-catfish-1.4.6
gzipping man pages under /nix/store/bh1zcvr0nlhdjs46fyfh8mm2p3n1c1gv-catfish-1.4.6/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bh1zcvr0nlhdjs46fyfh8mm2p3n1c1gv-catfish-1.4.6/lib  /nix/store/bh1zcvr0nlhdjs46fyfh8mm2p3n1c1gv-catfish-1.4.6/bin
patching script interpreter paths in /nix/store/bh1zcvr0nlhdjs46fyfh8mm2p3n1c1gv-catfish-1.4.6
checking for references to /build in /nix/store/bh1zcvr0nlhdjs46fyfh8mm2p3n1c1gv-catfish-1.4.6...
wrapping `/nix/store/bh1zcvr0nlhdjs46fyfh8mm2p3n1c1gv-catfish-1.4.6/bin/.catfish-wrapped'...
```

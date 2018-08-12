From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.6 -> 1.1.7
Date: Sun, 12 Aug 2018 18:30:05 +0000
Message-ID: <44933.c412362499@nixpkgs.nixlore.dev>
In-Reply-To: <44933@nixpkgs.nixlore.dev>
References: <44933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44933#issuecomment-412362499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44933&attempt_id=2e7bcca7-7873-4c08-b21e-820a84e273ff)

Attempted: borgbackup

Partial log (click to expand)
```
shrinking /nix/store/p27xfjirj42kdm8p7qpv94zdhradlrvz-borgbackup-1.1.7/lib/python3.6/site-packages/borg/platform/linux.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/p27xfjirj42kdm8p7qpv94zdhradlrvz-borgbackup-1.1.7/lib/python3.6/site-packages/borg/hashindex.cpython-36m-x86_64-linux-gnu.so
gzipping man pages under /nix/store/p27xfjirj42kdm8p7qpv94zdhradlrvz-borgbackup-1.1.7/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p27xfjirj42kdm8p7qpv94zdhradlrvz-borgbackup-1.1.7/lib  /nix/store/p27xfjirj42kdm8p7qpv94zdhradlrvz-borgbackup-1.1.7/bin
patching script interpreter paths in /nix/store/p27xfjirj42kdm8p7qpv94zdhradlrvz-borgbackup-1.1.7
checking for references to /build in /nix/store/p27xfjirj42kdm8p7qpv94zdhradlrvz-borgbackup-1.1.7...
wrapping `/nix/store/p27xfjirj42kdm8p7qpv94zdhradlrvz-borgbackup-1.1.7/bin/borg'...
wrapping `/nix/store/p27xfjirj42kdm8p7qpv94zdhradlrvz-borgbackup-1.1.7/bin/borgfs'...
/nix/store/p27xfjirj42kdm8p7qpv94zdhradlrvz-borgbackup-1.1.7
```

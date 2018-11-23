From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hound: 20170324 -> 2018-11-02
Date: Fri, 23 Nov 2018 12:44:16 +0000
Message-ID: <50947.c441232306@nixpkgs.nixlore.dev>
In-Reply-To: <50947@nixpkgs.nixlore.dev>
References: <50947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50947#issuecomment-441232306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50947&attempt_id=1c36d342-7f53-41f3-a4e6-9b3e345033ab)

Attempted: hound

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p7sp6vldfkd7mm0cb494xjmag9m51yws-hound-unstable-2018-11-02-bin
shrinking /nix/store/p7sp6vldfkd7mm0cb494xjmag9m51yws-hound-unstable-2018-11-02-bin/bin/hound
shrinking /nix/store/p7sp6vldfkd7mm0cb494xjmag9m51yws-hound-unstable-2018-11-02-bin/bin/houndd
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7sp6vldfkd7mm0cb494xjmag9m51yws-hound-unstable-2018-11-02-bin/bin
patching script interpreter paths in /nix/store/p7sp6vldfkd7mm0cb494xjmag9m51yws-hound-unstable-2018-11-02-bin
checking for references to /build in /nix/store/p7sp6vldfkd7mm0cb494xjmag9m51yws-hound-unstable-2018-11-02-bin...
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
/nix/store/p7sp6vldfkd7mm0cb494xjmag9m51yws-hound-unstable-2018-11-02-bin
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libytnef: 1.9.2 -> 1.9.3
Date: Sat, 11 Aug 2018 00:51:48 +0000
Message-ID: <44662.c412239090@nixpkgs.nixlore.dev>
In-Reply-To: <44662@nixpkgs.nixlore.dev>
References: <44662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44662#issuecomment-412239090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44662&attempt_id=7fbcada2-2786-4461-9ff6-745fe4d63b33)

Attempted: claws-mail

Partial log (click to expand)
```
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r301zdw446b1hpzcf1ffpzy416ixbcjd-claws-mail-3.16.0/lib  /nix/store/r301zdw446b1hpzcf1ffpzy416ixbcjd-claws-mail-3.16.0/bin
patching script interpreter paths in /nix/store/r301zdw446b1hpzcf1ffpzy416ixbcjd-claws-mail-3.16.0
checking for references to /build in /nix/store/r301zdw446b1hpzcf1ffpzy416ixbcjd-claws-mail-3.16.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/wf566dd0pzlparg1rjfgic5w12ljj035-claws-mail-3.16.0-dev
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wf566dd0pzlparg1rjfgic5w12ljj035-claws-mail-3.16.0-dev/lib
patching script interpreter paths in /nix/store/wf566dd0pzlparg1rjfgic5w12ljj035-claws-mail-3.16.0-dev
checking for references to /build in /nix/store/wf566dd0pzlparg1rjfgic5w12ljj035-claws-mail-3.16.0-dev...
/nix/store/r301zdw446b1hpzcf1ffpzy416ixbcjd-claws-mail-3.16.0
```

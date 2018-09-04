From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sound-juicer: fix build
Date: Tue, 04 Sep 2018 19:13:59 +0000
Message-ID: <46051.c418484959@nixpkgs.nixlore.dev>
In-Reply-To: <46051@nixpkgs.nixlore.dev>
References: <46051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46051#issuecomment-418484959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46051&attempt_id=6159de3c-0687-4aa3-b805-b61bcbbf22ff)

Attempted: sound-juicer

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/3csxdrmgxpjvp1lzz6dflp44dy47rppl-sound-juicer-3.16.1/bin/sound-juicer
shrinking RPATHs of ELF executables and libraries in /nix/store/3csxdrmgxpjvp1lzz6dflp44dy47rppl-sound-juicer-3.16.1
shrinking /nix/store/3csxdrmgxpjvp1lzz6dflp44dy47rppl-sound-juicer-3.16.1/bin/.sound-juicer-wrapped
gzipping man pages under /nix/store/3csxdrmgxpjvp1lzz6dflp44dy47rppl-sound-juicer-3.16.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3csxdrmgxpjvp1lzz6dflp44dy47rppl-sound-juicer-3.16.1/bin
patching script interpreter paths in /nix/store/3csxdrmgxpjvp1lzz6dflp44dy47rppl-sound-juicer-3.16.1
checking for references to /build in /nix/store/3csxdrmgxpjvp1lzz6dflp44dy47rppl-sound-juicer-3.16.1...
/nix/store/3csxdrmgxpjvp1lzz6dflp44dy47rppl-sound-juicer-3.16.1
```

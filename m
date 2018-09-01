From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "psmisc: 23.1 -> 23.2 (#45169)"
Date: Sat, 01 Sep 2018 21:08:32 +0000
Message-ID: <45918.c417887093@nixpkgs.nixlore.dev>
In-Reply-To: <45918@nixpkgs.nixlore.dev>
References: <45918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45918#issuecomment-417887093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45918&attempt_id=b2808f2b-c07f-4fe4-81b9-f54c71feface)

Attempted: psmisc

Partial log (click to expand)
```
shrinking /nix/store/bnh0d1n2lrzi79ii2zdkd9zs9dzx72zy-psmisc-23.1/bin/killall
shrinking /nix/store/bnh0d1n2lrzi79ii2zdkd9zs9dzx72zy-psmisc-23.1/bin/pslog
shrinking /nix/store/bnh0d1n2lrzi79ii2zdkd9zs9dzx72zy-psmisc-23.1/bin/pstree
shrinking /nix/store/bnh0d1n2lrzi79ii2zdkd9zs9dzx72zy-psmisc-23.1/bin/peekfd
gzipping man pages under /nix/store/bnh0d1n2lrzi79ii2zdkd9zs9dzx72zy-psmisc-23.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bnh0d1n2lrzi79ii2zdkd9zs9dzx72zy-psmisc-23.1/bin
patching script interpreter paths in /nix/store/bnh0d1n2lrzi79ii2zdkd9zs9dzx72zy-psmisc-23.1
checking for references to /build in /nix/store/bnh0d1n2lrzi79ii2zdkd9zs9dzx72zy-psmisc-23.1...
/nix/store/bnh0d1n2lrzi79ii2zdkd9zs9dzx72zy-psmisc-23.1
```

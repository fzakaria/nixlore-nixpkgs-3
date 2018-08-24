From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: 0.7.17 -> 0.7.18
Date: Fri, 24 Aug 2018 18:35:42 +0000
Message-ID: <45601.c415845700@nixpkgs.nixlore.dev>
In-Reply-To: <45601@nixpkgs.nixlore.dev>
References: <45601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45601#issuecomment-415845700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45601&attempt_id=39c8653e-0590-42e1-a0db-f741517148b4)

Attempted: duplicity

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/47cc89cia4wcwa20w60016y421b2mghc-duplicity-0.7.18
shrinking /nix/store/47cc89cia4wcwa20w60016y421b2mghc-duplicity-0.7.18/lib/python2.7/site-packages/duplicity/_librsync.so
gzipping man pages under /nix/store/47cc89cia4wcwa20w60016y421b2mghc-duplicity-0.7.18/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/47cc89cia4wcwa20w60016y421b2mghc-duplicity-0.7.18/lib  /nix/store/47cc89cia4wcwa20w60016y421b2mghc-duplicity-0.7.18/bin
patching script interpreter paths in /nix/store/47cc89cia4wcwa20w60016y421b2mghc-duplicity-0.7.18
checking for references to /build in /nix/store/47cc89cia4wcwa20w60016y421b2mghc-duplicity-0.7.18...
wrapping `/nix/store/47cc89cia4wcwa20w60016y421b2mghc-duplicity-0.7.18/bin/.rdiffdir-wrapped'...
wrapping `/nix/store/47cc89cia4wcwa20w60016y421b2mghc-duplicity-0.7.18/bin/..duplicity-wrapped-wrapped'...
```

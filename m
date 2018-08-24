From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib: 3.2 -> 3.3
Date: Fri, 24 Aug 2018 11:45:11 +0000
Message-ID: <45577.c415735184@nixpkgs.nixlore.dev>
In-Reply-To: <45577@nixpkgs.nixlore.dev>
References: <45577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45577#issuecomment-415735184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45577&attempt_id=2ee26cc4-ed7f-4118-9746-b24fd71cf73c)

Attempted: hamlib

Partial log (click to expand)
```
shrinking /nix/store/cwh2mvxicqrpmcndmvrpn38bizh874fz-hamlib-3.3/lib/tcl/Hamlib/hamlibtcl-3.3.so
shrinking /nix/store/cwh2mvxicqrpmcndmvrpn38bizh874fz-hamlib-3.3/lib/libhamlib++.so.2.1.3
shrinking /nix/store/cwh2mvxicqrpmcndmvrpn38bizh874fz-hamlib-3.3/lib/python2.7/site-packages/_Hamlib.so
shrinking /nix/store/cwh2mvxicqrpmcndmvrpn38bizh874fz-hamlib-3.3/lib/perl5/site_perl/5.28.0/x86_64-linux-thread-multi/auto/Hamlib/Hamlib.so
shrinking /nix/store/cwh2mvxicqrpmcndmvrpn38bizh874fz-hamlib-3.3/lib/libhamlib.so.2.1.3
gzipping man pages under /nix/store/cwh2mvxicqrpmcndmvrpn38bizh874fz-hamlib-3.3/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cwh2mvxicqrpmcndmvrpn38bizh874fz-hamlib-3.3/lib  /nix/store/cwh2mvxicqrpmcndmvrpn38bizh874fz-hamlib-3.3/bin
patching script interpreter paths in /nix/store/cwh2mvxicqrpmcndmvrpn38bizh874fz-hamlib-3.3
checking for references to /build in /nix/store/cwh2mvxicqrpmcndmvrpn38bizh874fz-hamlib-3.3...
```

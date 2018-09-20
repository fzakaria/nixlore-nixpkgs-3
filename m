From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workrave: 1.10.20 -> 1.10.21
Date: Thu, 20 Sep 2018 05:29:41 +0000
Message-ID: <46930.c423044815@nixpkgs.nixlore.dev>
In-Reply-To: <46930@nixpkgs.nixlore.dev>
References: <46930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46930#issuecomment-423044815
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46930&attempt_id=ebef189b-1aba-4257-9ec5-bc78b1452762)

Attempted: workrave

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/0ds5mysw5gl2c041mn04cghwg1ra43ib-workrave-1.10.21/bin/workrave
shrinking RPATHs of ELF executables and libraries in /nix/store/0ds5mysw5gl2c041mn04cghwg1ra43ib-workrave-1.10.21
shrinking /nix/store/0ds5mysw5gl2c041mn04cghwg1ra43ib-workrave-1.10.21/bin/.workrave-wrapped
shrinking /nix/store/0ds5mysw5gl2c041mn04cghwg1ra43ib-workrave-1.10.21/lib/libworkrave-private-1.0.so.0.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ds5mysw5gl2c041mn04cghwg1ra43ib-workrave-1.10.21/lib  /nix/store/0ds5mysw5gl2c041mn04cghwg1ra43ib-workrave-1.10.21/bin
patching script interpreter paths in /nix/store/0ds5mysw5gl2c041mn04cghwg1ra43ib-workrave-1.10.21
checking for references to /build in /nix/store/0ds5mysw5gl2c041mn04cghwg1ra43ib-workrave-1.10.21...
```

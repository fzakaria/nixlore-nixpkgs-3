From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20180710 -> 20180815
Date: Wed, 15 Aug 2018 23:06:08 +0000
Message-ID: <45067.c413367158@nixpkgs.nixlore.dev>
In-Reply-To: <45067@nixpkgs.nixlore.dev>
References: <45067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45067#issuecomment-413367158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45067&attempt_id=580e1f5d-12e2-4771-8e84-d38ccdbffc7e)

Attempted: eclib

Partial log (click to expand)
```
shrinking /nix/store/y1jrf9hqfn55l85ia8djh91pk1n2m5jn-eclib-20180815/bin/ecnf
shrinking /nix/store/y1jrf9hqfn55l85ia8djh91pk1n2m5jn-eclib-20180815/bin/pcurve
shrinking /nix/store/y1jrf9hqfn55l85ia8djh91pk1n2m5jn-eclib-20180815/bin/solve_conic
shrinking /nix/store/y1jrf9hqfn55l85ia8djh91pk1n2m5jn-eclib-20180815/lib/libec.so.4.0.0
gzipping man pages under /nix/store/y1jrf9hqfn55l85ia8djh91pk1n2m5jn-eclib-20180815/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y1jrf9hqfn55l85ia8djh91pk1n2m5jn-eclib-20180815/lib  /nix/store/y1jrf9hqfn55l85ia8djh91pk1n2m5jn-eclib-20180815/bin
patching script interpreter paths in /nix/store/y1jrf9hqfn55l85ia8djh91pk1n2m5jn-eclib-20180815
checking for references to /build in /nix/store/y1jrf9hqfn55l85ia8djh91pk1n2m5jn-eclib-20180815...
/nix/store/y1jrf9hqfn55l85ia8djh91pk1n2m5jn-eclib-20180815
```

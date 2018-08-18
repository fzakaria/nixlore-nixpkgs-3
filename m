From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.6.2 -> 4.7
Date: Sat, 18 Aug 2018 04:39:57 +0000
Message-ID: <45186.c414031850@nixpkgs.nixlore.dev>
In-Reply-To: <45186@nixpkgs.nixlore.dev>
References: <45186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45186#issuecomment-414031850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45186&attempt_id=1584fa67-6a38-4dac-a78f-57ab4a943d21)

Attempted: mercurialFull

Partial log (click to expand)
```
shrinking /nix/store/fak38lxhaxgw9dcbvcswmwhsh0q7il34-mercurial-4.7/lib/python2.7/site-packages/mercurial/thirdparty/zope/interface/_zope_interface_coptimizations.so
shrinking /nix/store/fak38lxhaxgw9dcbvcswmwhsh0q7il34-mercurial-4.7/lib/python2.7/site-packages/mercurial/zstd.so
gzipping man pages under /nix/store/fak38lxhaxgw9dcbvcswmwhsh0q7il34-mercurial-4.7/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/fak38lxhaxgw9dcbvcswmwhsh0q7il34-mercurial-4.7/lib  /nix/store/fak38lxhaxgw9dcbvcswmwhsh0q7il34-mercurial-4.7/bin
patching script interpreter paths in /nix/store/fak38lxhaxgw9dcbvcswmwhsh0q7il34-mercurial-4.7
/nix/store/fak38lxhaxgw9dcbvcswmwhsh0q7il34-mercurial-4.7/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fakd8mjrxp1lip2kp0qpagd3ylz1r0p0-python-2.7.15/bin/python"
checking for references to /build in /nix/store/fak38lxhaxgw9dcbvcswmwhsh0q7il34-mercurial-4.7...
wrapping `/nix/store/fak38lxhaxgw9dcbvcswmwhsh0q7il34-mercurial-4.7/bin/.hg-wrapped'...
/nix/store/fak38lxhaxgw9dcbvcswmwhsh0q7il34-mercurial-4.7
```

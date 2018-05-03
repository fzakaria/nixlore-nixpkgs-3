From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.10.1 -> 1.10.2
Date: Thu, 03 May 2018 01:56:10 +0000
Message-ID: <39894.c386172425@nixpkgs.nixlore.dev>
In-Reply-To: <39894@nixpkgs.nixlore.dev>
References: <39894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39894#issuecomment-386172425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39894&attempt_id=be275fda-27fa-4ca1-bc59-1b38993e6d46)

Attempted: go

Partial log (click to expand)
```
shrinking /nix/store/fvjjwc8p18bpsgr7rpdrbdpnb6rz2z4i-mercurial-4.5.2/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/fvjjwc8p18bpsgr7rpdrbdpnb6rz2z4i-mercurial-4.5.2/share/man/
strip is /nix/store/mlcnqzwci6q9cw1zfsfzzdphcyjks2n5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fvjjwc8p18bpsgr7rpdrbdpnb6rz2z4i-mercurial-4.5.2/lib  /nix/store/fvjjwc8p18bpsgr7rpdrbdpnb6rz2z4i-mercurial-4.5.2/bin
patching script interpreter paths in /nix/store/fvjjwc8p18bpsgr7rpdrbdpnb6rz2z4i-mercurial-4.5.2
/nix/store/fvjjwc8p18bpsgr7rpdrbdpnb6rz2z4i-mercurial-4.5.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/23nq09xwn148l4z79kbvsx6y6cyk0rg4-python-2.7.14/bin/python"
checking for references to /build in /nix/store/fvjjwc8p18bpsgr7rpdrbdpnb6rz2z4i-mercurial-4.5.2...
wrapping `/nix/store/fvjjwc8p18bpsgr7rpdrbdpnb6rz2z4i-mercurial-4.5.2/bin/.hg-wrapped'...
cannot build derivation '/nix/store/chqi6shhy7maqyhdlmwvnphd1n6jjh8d-go-1.10.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/chqi6shhy7maqyhdlmwvnphd1n6jjh8d-go-1.10.2.drv' failed
```

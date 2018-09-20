From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwic: 0.7.5 -> 0.7.6
Date: Thu, 20 Sep 2018 15:26:54 +0000
Message-ID: <46995.c423226366@nixpkgs.nixlore.dev>
In-Reply-To: <46995@nixpkgs.nixlore.dev>
References: <46995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46995#issuecomment-423226366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46995&attempt_id=5a65aba9-92f5-4c68-802f-c2bf063853e6)

Attempted: mwic

Partial log (click to expand)
```
install -p -D -m644 dict/pl /nix/store/daihal7djwdappby7kwsw436gm502r91-mwic-0.7.6/share/mwic/dict/pl
# manual page:
install -p -D -m644 doc/mwic.1 /nix/store/daihal7djwdappby7kwsw436gm502r91-mwic-0.7.6/share/man/man1/mwic.1
post-installation fixup
gzipping man pages under /nix/store/daihal7djwdappby7kwsw436gm502r91-mwic-0.7.6/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/daihal7djwdappby7kwsw436gm502r91-mwic-0.7.6/bin
patching script interpreter paths in /nix/store/daihal7djwdappby7kwsw436gm502r91-mwic-0.7.6
/nix/store/daihal7djwdappby7kwsw436gm502r91-mwic-0.7.6/bin/mwic: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/dlswl7xjvh3bsfydygqzi2n0f82p5d9p-python3-3.6.6/bin/python3"
/nix/store/daihal7djwdappby7kwsw436gm502r91-mwic-0.7.6
```

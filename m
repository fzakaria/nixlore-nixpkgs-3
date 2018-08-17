From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.6.2 -> 4.7
Date: Fri, 17 Aug 2018 04:53:39 +0000
Message-ID: <45186.c413757198@nixpkgs.nixlore.dev>
In-Reply-To: <45186@nixpkgs.nixlore.dev>
References: <45186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45186#issuecomment-413757198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45186&attempt_id=90542bec-e62e-46be-a70e-cc169798438c)

Attempted: mercurialFull

Partial log (click to expand)
```
shrinking /nix/store/1bjar641zq2k580ss65lh7g09ddl6jjm-mercurial-4.7/lib/python2.7/site-packages/mercurial/thirdparty/zope/interface/_zope_interface_coptimizations.so
shrinking /nix/store/1bjar641zq2k580ss65lh7g09ddl6jjm-mercurial-4.7/lib/python2.7/site-packages/mercurial/zstd.so
gzipping man pages under /nix/store/1bjar641zq2k580ss65lh7g09ddl6jjm-mercurial-4.7/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1bjar641zq2k580ss65lh7g09ddl6jjm-mercurial-4.7/lib  /nix/store/1bjar641zq2k580ss65lh7g09ddl6jjm-mercurial-4.7/bin
patching script interpreter paths in /nix/store/1bjar641zq2k580ss65lh7g09ddl6jjm-mercurial-4.7
/nix/store/1bjar641zq2k580ss65lh7g09ddl6jjm-mercurial-4.7/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
checking for references to /build in /nix/store/1bjar641zq2k580ss65lh7g09ddl6jjm-mercurial-4.7...
wrapping `/nix/store/1bjar641zq2k580ss65lh7g09ddl6jjm-mercurial-4.7/bin/.hg-wrapped'...
/nix/store/1bjar641zq2k580ss65lh7g09ddl6jjm-mercurial-4.7
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.7 -> 4.7.1
Date: Fri, 07 Sep 2018 00:32:56 +0000
Message-ID: <46243.c419283556@nixpkgs.nixlore.dev>
In-Reply-To: <46243@nixpkgs.nixlore.dev>
References: <46243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46243#issuecomment-419283556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46243&attempt_id=a27a004c-d12f-457e-a0c9-68a98bddfc62)

Attempted: mercurialFull

Partial log (click to expand)
```
install: creating directory '/nix/store/zpgq7d4dkbjggv0ficlmz6h47mxgcdzb-mercurial-4.7.1/share/bash-completion/completions'
'contrib/bash_completion' -> '/nix/store/zpgq7d4dkbjggv0ficlmz6h47mxgcdzb-mercurial-4.7.1/share/bash-completion/completions/mercurial'
post-installation fixup
gzipping man pages under /nix/store/zpgq7d4dkbjggv0ficlmz6h47mxgcdzb-mercurial-4.7.1/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zpgq7d4dkbjggv0ficlmz6h47mxgcdzb-mercurial-4.7.1/lib  /nix/store/zpgq7d4dkbjggv0ficlmz6h47mxgcdzb-mercurial-4.7.1/bin
patching script interpreter paths in /nix/store/zpgq7d4dkbjggv0ficlmz6h47mxgcdzb-mercurial-4.7.1
/nix/store/zpgq7d4dkbjggv0ficlmz6h47mxgcdzb-mercurial-4.7.1/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python"
wrapping `/nix/store/zpgq7d4dkbjggv0ficlmz6h47mxgcdzb-mercurial-4.7.1/bin/.hg-wrapped'...
/nix/store/zpgq7d4dkbjggv0ficlmz6h47mxgcdzb-mercurial-4.7.1
```

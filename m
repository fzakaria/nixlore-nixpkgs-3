From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.7.2 -> 4.8
Date: Fri, 09 Nov 2018 17:13:56 +0000
Message-ID: <50037.c437428833@nixpkgs.nixlore.dev>
In-Reply-To: <50037@nixpkgs.nixlore.dev>
References: <50037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50037#issuecomment-437428833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50037&attempt_id=aa2ebb7d-2ef2-453c-87d8-f01a97b7682c)

Attempted: mercurialFull

Partial log (click to expand)
```
install: creating directory '/nix/store/n40rg7g56cgcbms0y4xbg1j8qg8i66xv-mercurial-4.8/share/bash-completion/completions'
'contrib/bash_completion' -> '/nix/store/n40rg7g56cgcbms0y4xbg1j8qg8i66xv-mercurial-4.8/share/bash-completion/completions/mercurial'
post-installation fixup
gzipping man pages under /nix/store/n40rg7g56cgcbms0y4xbg1j8qg8i66xv-mercurial-4.8/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n40rg7g56cgcbms0y4xbg1j8qg8i66xv-mercurial-4.8/lib  /nix/store/n40rg7g56cgcbms0y4xbg1j8qg8i66xv-mercurial-4.8/bin
patching script interpreter paths in /nix/store/n40rg7g56cgcbms0y4xbg1j8qg8i66xv-mercurial-4.8
/nix/store/n40rg7g56cgcbms0y4xbg1j8qg8i66xv-mercurial-4.8/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python"
wrapping `/nix/store/n40rg7g56cgcbms0y4xbg1j8qg8i66xv-mercurial-4.8/bin/.hg-wrapped'...
/nix/store/n40rg7g56cgcbms0y4xbg1j8qg8i66xv-mercurial-4.8
```

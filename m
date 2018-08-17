From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.6.2 -> 4.7
Date: Fri, 17 Aug 2018 05:06:55 +0000
Message-ID: <45186.c413758833@nixpkgs.nixlore.dev>
In-Reply-To: <45186@nixpkgs.nixlore.dev>
References: <45186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45186#issuecomment-413758833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45186&attempt_id=193e4c60-4baa-4e99-a989-0af749b93907)

Attempted: mercurialFull

Partial log (click to expand)
```
install: creating directory '/nix/store/ja61fv7gl8qj4cv64xln88xwfc20p04r-mercurial-4.7/share/bash-completion/completions'
'contrib/bash_completion' -> '/nix/store/ja61fv7gl8qj4cv64xln88xwfc20p04r-mercurial-4.7/share/bash-completion/completions/mercurial'
post-installation fixup
gzipping man pages under /nix/store/ja61fv7gl8qj4cv64xln88xwfc20p04r-mercurial-4.7/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ja61fv7gl8qj4cv64xln88xwfc20p04r-mercurial-4.7/lib  /nix/store/ja61fv7gl8qj4cv64xln88xwfc20p04r-mercurial-4.7/bin
patching script interpreter paths in /nix/store/ja61fv7gl8qj4cv64xln88xwfc20p04r-mercurial-4.7
/nix/store/ja61fv7gl8qj4cv64xln88xwfc20p04r-mercurial-4.7/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/lcb5fjx5qind424zfx8adrd3f1rn5xar-python-2.7.15/bin/python"
wrapping `/nix/store/ja61fv7gl8qj4cv64xln88xwfc20p04r-mercurial-4.7/bin/.hg-wrapped'...
/nix/store/ja61fv7gl8qj4cv64xln88xwfc20p04r-mercurial-4.7
```

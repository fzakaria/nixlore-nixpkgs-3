From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mercurial: 4.5.2 -> 4.5.3
Date: Mon, 23 Apr 2018 03:58:46 +0000
Message-ID: <39081.c383447715@nixpkgs.nixlore.dev>
In-Reply-To: <39081@nixpkgs.nixlore.dev>
References: <39081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39081#issuecomment-383447715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39081&attempt_id=7532450e-2b35-47e8-9ce3-5dc724594a54)

Attempted: mercurial

The following builds were skipped because they don't evaluate on x86_64-darwin: tortoisehg

Partial log (click to expand)
```
install: creating directory '/nix/store/41nq6b5djw9137w2y8xihgqnm8zsrf8i-mercurial-4.5.3/share/bash-completion/completions'
'contrib/bash_completion' -> '/nix/store/41nq6b5djw9137w2y8xihgqnm8zsrf8i-mercurial-4.5.3/share/bash-completion/completions/mercurial'
post-installation fixup
gzipping man pages under /nix/store/41nq6b5djw9137w2y8xihgqnm8zsrf8i-mercurial-4.5.3/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/41nq6b5djw9137w2y8xihgqnm8zsrf8i-mercurial-4.5.3/lib  /nix/store/41nq6b5djw9137w2y8xihgqnm8zsrf8i-mercurial-4.5.3/bin
patching script interpreter paths in /nix/store/41nq6b5djw9137w2y8xihgqnm8zsrf8i-mercurial-4.5.3
/nix/store/41nq6b5djw9137w2y8xihgqnm8zsrf8i-mercurial-4.5.3/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/10f4qxb00wk9j6cicd9h1qzwqgnc36ji-python-2.7.14/bin/python"
wrapping `/nix/store/41nq6b5djw9137w2y8xihgqnm8zsrf8i-mercurial-4.5.3/bin/.hg-wrapped'...
/nix/store/41nq6b5djw9137w2y8xihgqnm8zsrf8i-mercurial-4.5.3
```

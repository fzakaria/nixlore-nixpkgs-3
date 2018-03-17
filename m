From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 4.5 -> 4.5.2
Date: Sat, 17 Mar 2018 06:14:30 +0000
Message-ID: <37219.c373897704@nixpkgs.nixlore.dev>
In-Reply-To: <37219@nixpkgs.nixlore.dev>
References: <37219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37219#issuecomment-373897704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37219&attempt_id=28658f9f-bd4c-4459-8504-7dc77b0c3dae)

Attempted: mercurial

Partial log (click to expand)
```
install: creating directory '/nix/store/l6vjb1f08d4hzpmxi3187m79bgdsrh09-mercurial-4.5.2/share/bash-completion/completions'
'contrib/bash_completion' -> '/nix/store/l6vjb1f08d4hzpmxi3187m79bgdsrh09-mercurial-4.5.2/share/bash-completion/completions/mercurial'
post-installation fixup
gzipping man pages under /nix/store/l6vjb1f08d4hzpmxi3187m79bgdsrh09-mercurial-4.5.2/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l6vjb1f08d4hzpmxi3187m79bgdsrh09-mercurial-4.5.2/lib  /nix/store/l6vjb1f08d4hzpmxi3187m79bgdsrh09-mercurial-4.5.2/bin
patching script interpreter paths in /nix/store/l6vjb1f08d4hzpmxi3187m79bgdsrh09-mercurial-4.5.2
/nix/store/l6vjb1f08d4hzpmxi3187m79bgdsrh09-mercurial-4.5.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/3718rlrfyagq6ld783wa5a09fd6fsxir-python-2.7.14/bin/python"
wrapping `/nix/store/l6vjb1f08d4hzpmxi3187m79bgdsrh09-mercurial-4.5.2/bin/.hg-wrapped'...
/nix/store/l6vjb1f08d4hzpmxi3187m79bgdsrh09-mercurial-4.5.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.7.1 -> 4.7.2
Date: Wed, 03 Oct 2018 14:09:10 +0000
Message-ID: <47759.c426651487@nixpkgs.nixlore.dev>
In-Reply-To: <47759@nixpkgs.nixlore.dev>
References: <47759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47759#issuecomment-426651487
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47759&attempt_id=d6619efe-8fb3-4c80-9c4e-30738c9e63ce)

Attempted: mercurialFull

Partial log (click to expand)
```
install: creating directory '/nix/store/70w440yj7nqdlvj2fi68yy8yxf42l2wg-mercurial-4.7.2/share/bash-completion/completions'
'contrib/bash_completion' -> '/nix/store/70w440yj7nqdlvj2fi68yy8yxf42l2wg-mercurial-4.7.2/share/bash-completion/completions/mercurial'
post-installation fixup
gzipping man pages under /nix/store/70w440yj7nqdlvj2fi68yy8yxf42l2wg-mercurial-4.7.2/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/70w440yj7nqdlvj2fi68yy8yxf42l2wg-mercurial-4.7.2/lib  /nix/store/70w440yj7nqdlvj2fi68yy8yxf42l2wg-mercurial-4.7.2/bin
patching script interpreter paths in /nix/store/70w440yj7nqdlvj2fi68yy8yxf42l2wg-mercurial-4.7.2
/nix/store/70w440yj7nqdlvj2fi68yy8yxf42l2wg-mercurial-4.7.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/kbbflk43sl5lws65xgv40njlz7fib9nq-python-2.7.15/bin/python"
wrapping `/nix/store/70w440yj7nqdlvj2fi68yy8yxf42l2wg-mercurial-4.7.2/bin/.hg-wrapped'...
/nix/store/70w440yj7nqdlvj2fi68yy8yxf42l2wg-mercurial-4.7.2
```

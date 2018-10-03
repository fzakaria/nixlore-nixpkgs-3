From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeself: backport megastep/makeself#142
Date: Wed, 03 Oct 2018 17:36:31 +0000
Message-ID: <45285.c426728002@nixpkgs.nixlore.dev>
In-Reply-To: <45285@nixpkgs.nixlore.dev>
References: <45285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45285#issuecomment-426728002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45285&attempt_id=c653dd12-be6d-4340-969e-4b9c22fe161d)

Attempted: makeself

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/wjyafajb8px90z6qcc7vysf5w2w3cgh4-makeself-2.4.0/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wjyafajb8px90z6qcc7vysf5w2w3cgh4-makeself-2.4.0/bin
patching script interpreter paths in /nix/store/wjyafajb8px90z6qcc7vysf5w2w3cgh4-makeself-2.4.0
/nix/store/wjyafajb8px90z6qcc7vysf5w2w3cgh4-makeself-2.4.0/bin/makeself: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/wjyafajb8px90z6qcc7vysf5w2w3cgh4-makeself-2.4.0
```

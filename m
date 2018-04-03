From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: disable parallel building
Date: Tue, 03 Apr 2018 11:45:25 +0000
Message-ID: <38381.c378221636@nixpkgs.nixlore.dev>
In-Reply-To: <38381@nixpkgs.nixlore.dev>
References: <38381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38381#issuecomment-378221636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38381&attempt_id=c6d1f7e6-85a1-4389-9953-81c7faf2fab7)

Attempted: mailutils

Partial log (click to expand)
```
shrinking /nix/store/cyaiz58imyhshcw8b8snkz38aab813kl-mailutils-3.2/lib/libmailutils.so.5.0.2
gzipping man pages under /nix/store/cyaiz58imyhshcw8b8snkz38aab813kl-mailutils-3.2/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cyaiz58imyhshcw8b8snkz38aab813kl-mailutils-3.2/lib  /nix/store/cyaiz58imyhshcw8b8snkz38aab813kl-mailutils-3.2/bin  /nix/store/cyaiz58imyhshcw8b8snkz38aab813kl-mailutils-3.2/sbin
patching script interpreter paths in /nix/store/cyaiz58imyhshcw8b8snkz38aab813kl-mailutils-3.2
/nix/store/cyaiz58imyhshcw8b8snkz38aab813kl-mailutils-3.2/bin/guimb: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/cyaiz58imyhshcw8b8snkz38aab813kl-mailutils-3.2/bin/mailutils-config: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/cyaiz58imyhshcw8b8snkz38aab813kl-mailutils-3.2...
moving /nix/store/cyaiz58imyhshcw8b8snkz38aab813kl-mailutils-3.2/sbin/* to /nix/store/cyaiz58imyhshcw8b8snkz38aab813kl-mailutils-3.2/bin
/nix/store/cyaiz58imyhshcw8b8snkz38aab813kl-mailutils-3.2
```

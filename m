From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: fix version wildcard
Date: Sun, 04 Feb 2018 02:28:55 +0000
Message-ID: <34577.c362875151@nixpkgs.nixlore.dev>
In-Reply-To: <34577@nixpkgs.nixlore.dev>
References: <34577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34577#issuecomment-362875151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34577&attempt_id=none)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9zmd5dpax42a13ly2q1g3p6ki9s60ihj-notmuch-0.26
shrinking /nix/store/9zmd5dpax42a13ly2q1g3p6ki9s60ihj-notmuch-0.26/bin/notmuch
shrinking /nix/store/9zmd5dpax42a13ly2q1g3p6ki9s60ihj-notmuch-0.26/lib/libnotmuch.so.5.0.0
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9zmd5dpax42a13ly2q1g3p6ki9s60ihj-notmuch-0.26/lib  /nix/store/9zmd5dpax42a13ly2q1g3p6ki9s60ihj-notmuch-0.26/bin 
patching script interpreter paths in /nix/store/9zmd5dpax42a13ly2q1g3p6ki9s60ihj-notmuch-0.26
/nix/store/9zmd5dpax42a13ly2q1g3p6ki9s60ihj-notmuch-0.26/bin/notmuch-emacs-mua: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-notmuch-0.26.drv-0 in /nix/store/9zmd5dpax42a13ly2q1g3p6ki9s60ihj-notmuch-0.26...
/nix/store/9zmd5dpax42a13ly2q1g3p6ki9s60ihj-notmuch-0.26
```

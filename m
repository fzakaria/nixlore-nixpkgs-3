From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: use test-database in checkPhase
Date: Fri, 05 Oct 2018 06:43:07 +0000
Message-ID: <47871.c427262428@nixpkgs.nixlore.dev>
In-Reply-To: <47871@nixpkgs.nixlore.dev>
References: <47871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47871#issuecomment-427262428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47871&attempt_id=dbcaeac2-4ea7-45d4-8d28-604f4820385c)

Attempted: notmuch

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wk48b5vbgmg9w20b4gxxa104khipzh6j-notmuch-0.27
shrinking /nix/store/wk48b5vbgmg9w20b4gxxa104khipzh6j-notmuch-0.27/lib/libnotmuch.so.5.2.0
shrinking /nix/store/wk48b5vbgmg9w20b4gxxa104khipzh6j-notmuch-0.27/bin/notmuch
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wk48b5vbgmg9w20b4gxxa104khipzh6j-notmuch-0.27/lib  /nix/store/wk48b5vbgmg9w20b4gxxa104khipzh6j-notmuch-0.27/bin
patching script interpreter paths in /nix/store/wk48b5vbgmg9w20b4gxxa104khipzh6j-notmuch-0.27
/nix/store/wk48b5vbgmg9w20b4gxxa104khipzh6j-notmuch-0.27/bin/notmuch-emacs-mua: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wk48b5vbgmg9w20b4gxxa104khipzh6j-notmuch-0.27...
/nix/store/wk48b5vbgmg9w20b4gxxa104khipzh6j-notmuch-0.27
```

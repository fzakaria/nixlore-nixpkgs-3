From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.6 -> 3.7
Date: Fri, 08 Jun 2018 17:10:10 +0000
Message-ID: <41564.c395826024@nixpkgs.nixlore.dev>
In-Reply-To: <41564@nixpkgs.nixlore.dev>
References: <41564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41564#issuecomment-395826024
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41564&attempt_id=b986cdcf-81ba-4776-8bc7-0bff0270ec21)

Attempted: xfstests

Partial log (click to expand)
```
shrinking /nix/store/xj385hw10jsvcmsw00xbd3h9jffmj14s-xfstests-2018-04-11/lib/xfstests/src/t_encrypted_d_revalidate
shrinking /nix/store/xj385hw10jsvcmsw00xbd3h9jffmj14s-xfstests-2018-04-11/lib/xfstests/src/fiemap-tester
shrinking /nix/store/xj385hw10jsvcmsw00xbd3h9jffmj14s-xfstests-2018-04-11/lib/xfstests/src/open_by_handle
shrinking /nix/store/xj385hw10jsvcmsw00xbd3h9jffmj14s-xfstests-2018-04-11/lib/xfstests/src/fssum
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xj385hw10jsvcmsw00xbd3h9jffmj14s-xfstests-2018-04-11/lib  /nix/store/xj385hw10jsvcmsw00xbd3h9jffmj14s-xfstests-2018-04-11/bin
patching script interpreter paths in /nix/store/xj385hw10jsvcmsw00xbd3h9jffmj14s-xfstests-2018-04-11
/nix/store/xj385hw10jsvcmsw00xbd3h9jffmj14s-xfstests-2018-04-11/bin/xfstests-check: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/xj385hw10jsvcmsw00xbd3h9jffmj14s-xfstests-2018-04-11...
/nix/store/xj385hw10jsvcmsw00xbd3h9jffmj14s-xfstests-2018-04-11
```

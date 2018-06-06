From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.170 -> 0.171
Date: Wed, 06 Jun 2018 12:32:45 +0000
Message-ID: <41574.c395051943@nixpkgs.nixlore.dev>
In-Reply-To: <41574@nixpkgs.nixlore.dev>
References: <41574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41574#issuecomment-395051943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41574&attempt_id=91af1379-5ede-4950-87b7-f63d99038e07)

Attempted: elfutils

Partial log (click to expand)
```
shrinking /nix/store/742pb58l3dabnraf988m4xvmccqyf85w-elfutils-0.171/lib/elfutils/libebl_m68k-0.171.so
shrinking /nix/store/742pb58l3dabnraf988m4xvmccqyf85w-elfutils-0.171/lib/elfutils/libebl_i386-0.171.so
shrinking /nix/store/742pb58l3dabnraf988m4xvmccqyf85w-elfutils-0.171/lib/elfutils/libebl_tilegx-0.171.so
shrinking /nix/store/742pb58l3dabnraf988m4xvmccqyf85w-elfutils-0.171/lib/libdw-0.171.so
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/742pb58l3dabnraf988m4xvmccqyf85w-elfutils-0.171/lib  /nix/store/742pb58l3dabnraf988m4xvmccqyf85w-elfutils-0.171/bin
patching script interpreter paths in /nix/store/742pb58l3dabnraf988m4xvmccqyf85w-elfutils-0.171
/nix/store/742pb58l3dabnraf988m4xvmccqyf85w-elfutils-0.171/bin/eu-make-debug-archive: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/742pb58l3dabnraf988m4xvmccqyf85w-elfutils-0.171...
/nix/store/742pb58l3dabnraf988m4xvmccqyf85w-elfutils-0.171
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: 2018-03-10 -> 2018-08-22
Date: Mon, 15 Oct 2018 17:39:43 +0000
Message-ID: <48472.c429946192@nixpkgs.nixlore.dev>
In-Reply-To: <48472@nixpkgs.nixlore.dev>
References: <48472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48472#issuecomment-429946192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48472&attempt_id=266369fe-44d8-4ecb-a5e4-ddca4964aed3)

Attempted: lkl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/n78525w27cfzxxdv72ifb6g7zl0jdzin-lkl-2018-08-22
shrinking /nix/store/n78525w27cfzxxdv72ifb6g7zl0jdzin-lkl-2018-08-22/bin/lklfuse
shrinking /nix/store/n78525w27cfzxxdv72ifb6g7zl0jdzin-lkl-2018-08-22/bin/fs2tar
shrinking /nix/store/n78525w27cfzxxdv72ifb6g7zl0jdzin-lkl-2018-08-22/bin/cptofs
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n78525w27cfzxxdv72ifb6g7zl0jdzin-lkl-2018-08-22/bin
patching script interpreter paths in /nix/store/n78525w27cfzxxdv72ifb6g7zl0jdzin-lkl-2018-08-22
/nix/store/n78525w27cfzxxdv72ifb6g7zl0jdzin-lkl-2018-08-22/bin/lkl-hijack.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/n78525w27cfzxxdv72ifb6g7zl0jdzin-lkl-2018-08-22...
/nix/store/p5g9nrvhddnqgcxwf9j9qqms8awzq0jh-lkl-2018-08-22-dev
```

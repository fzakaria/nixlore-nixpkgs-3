From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnumake3: remove
Date: Thu, 15 Nov 2018 17:55:38 +0000
Message-ID: <37658.c439132360@nixpkgs.nixlore.dev>
In-Reply-To: <37658@nixpkgs.nixlore.dev>
References: <37658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37658#issuecomment-439132360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37658&attempt_id=13a40524-1f8b-4977-8a22-944ed47721b0)

Attempted: coq2html, lensfun, ngrep

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bx86kap9006ph5gx73q90n3k82g95h24-lensfun-0.3.95
shrinking /nix/store/bx86kap9006ph5gx73q90n3k82g95h24-lensfun-0.3.95/lib/liblensfun.so.0.3.95
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bx86kap9006ph5gx73q90n3k82g95h24-lensfun-0.3.95/lib  /nix/store/bx86kap9006ph5gx73q90n3k82g95h24-lensfun-0.3.95/bin
patching script interpreter paths in /nix/store/bx86kap9006ph5gx73q90n3k82g95h24-lensfun-0.3.95
/nix/store/bx86kap9006ph5gx73q90n3k82g95h24-lensfun-0.3.95/bin/g-lensfun-update-data: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/bx86kap9006ph5gx73q90n3k82g95h24-lensfun-0.3.95...
/nix/store/vb35xm30x7hym6avplmdmy4g67bfsyi2-coq2html-20170720
/nix/store/bx86kap9006ph5gx73q90n3k82g95h24-lensfun-0.3.95
/nix/store/fh1rzbwhzfxkp8islshfy8s56czplfmw-ngrep-1.47
```

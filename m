From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 2018 -> 2018.1
Date: Fri, 08 Jun 2018 14:11:15 +0000
Message-ID: <41689.c395773165@nixpkgs.nixlore.dev>
In-Reply-To: <41689@nixpkgs.nixlore.dev>
References: <41689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41689#issuecomment-395773165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41689&attempt_id=10221bf3-6c1f-4126-81b1-b70aa33f2446)

Attempted: gromacs

Partial log (click to expand)
```
-- Installing: /nix/store/jg86la7h03cvn1x222yjnmgsl0z7jg78-gromacs-2018.1/bin/gmx-completion-gmx.bash
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jg86la7h03cvn1x222yjnmgsl0z7jg78-gromacs-2018.1
shrinking /nix/store/jg86la7h03cvn1x222yjnmgsl0z7jg78-gromacs-2018.1/lib/libgromacs.so.3.1.0
shrinking /nix/store/jg86la7h03cvn1x222yjnmgsl0z7jg78-gromacs-2018.1/bin/gmx
gzipping man pages under /nix/store/jg86la7h03cvn1x222yjnmgsl0z7jg78-gromacs-2018.1/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jg86la7h03cvn1x222yjnmgsl0z7jg78-gromacs-2018.1/lib  /nix/store/jg86la7h03cvn1x222yjnmgsl0z7jg78-gromacs-2018.1/bin
patching script interpreter paths in /nix/store/jg86la7h03cvn1x222yjnmgsl0z7jg78-gromacs-2018.1
checking for references to /build in /nix/store/jg86la7h03cvn1x222yjnmgsl0z7jg78-gromacs-2018.1...
```

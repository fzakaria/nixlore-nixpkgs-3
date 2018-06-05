From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctmg: add 1.2
Date: Tue, 05 Jun 2018 19:06:56 +0000
Message-ID: <41492.c394825153@nixpkgs.nixlore.dev>
In-Reply-To: <41492@nixpkgs.nixlore.dev>
References: <41492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41492#issuecomment-394825153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41492&attempt_id=ef17da83-6f88-4993-b333-37ef76f0b210)

Attempted: ctmg

Partial log (click to expand)
```
Run "sudo make install" to install ctmg
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hl2slj5z9kcl3b3bchfrgvvw4l615fd4-ctmg-1.2
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hl2slj5z9kcl3b3bchfrgvvw4l615fd4-ctmg-1.2/bin
patching script interpreter paths in /nix/store/hl2slj5z9kcl3b3bchfrgvvw4l615fd4-ctmg-1.2
/nix/store/hl2slj5z9kcl3b3bchfrgvvw4l615fd4-ctmg-1.2/bin/ctmg: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/hl2slj5z9kcl3b3bchfrgvvw4l615fd4-ctmg-1.2...
/nix/store/hl2slj5z9kcl3b3bchfrgvvw4l615fd4-ctmg-1.2
```

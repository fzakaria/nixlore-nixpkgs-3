From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 333 -> 335
Date: Thu, 16 Aug 2018 18:02:19 +0000
Message-ID: <45120.c413633568@nixpkgs.nixlore.dev>
In-Reply-To: <45120@nixpkgs.nixlore.dev>
References: <45120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45120#issuecomment-413633568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45120&attempt_id=e0a2cf58-8d3b-4ab6-92f6-f2b630cb9775)

Attempted: xterm

Partial log (click to expand)
```
Completed installation of executables and documentation.
Use "make install-ti" to install terminfo description.
post-installation fixup
gzipping man pages under /nix/store/vxv33k48jv7jg7ik81y4dziwc4sbkaac-xterm-335/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vxv33k48jv7jg7ik81y4dziwc4sbkaac-xterm-335/lib  /nix/store/vxv33k48jv7jg7ik81y4dziwc4sbkaac-xterm-335/bin
patching script interpreter paths in /nix/store/vxv33k48jv7jg7ik81y4dziwc4sbkaac-xterm-335
/nix/store/vxv33k48jv7jg7ik81y4dziwc4sbkaac-xterm-335/bin/.uxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
/nix/store/vxv33k48jv7jg7ik81y4dziwc4sbkaac-xterm-335/bin/.koi8rxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
/nix/store/vxv33k48jv7jg7ik81y4dziwc4sbkaac-xterm-335
```

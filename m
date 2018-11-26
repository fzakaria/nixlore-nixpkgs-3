From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcenter: init at 0.5.0
Date: Mon, 26 Nov 2018 00:49:08 +0000
Message-ID: <49267.c441489584@nixpkgs.nixlore.dev>
In-Reply-To: <49267@nixpkgs.nixlore.dev>
References: <49267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49267#issuecomment-441489584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49267&attempt_id=3c421e01-4165-4372-b2b7-3bbacdaf97d2)

Attempted: pgcenter

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lxmk8iq7bxl8cjkyikmqfapi7xgfmajz-pgcenter-0.5.0-bin
shrinking /nix/store/lxmk8iq7bxl8cjkyikmqfapi7xgfmajz-pgcenter-0.5.0-bin/bin/pgcenter
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lxmk8iq7bxl8cjkyikmqfapi7xgfmajz-pgcenter-0.5.0-bin/bin
patching script interpreter paths in /nix/store/lxmk8iq7bxl8cjkyikmqfapi7xgfmajz-pgcenter-0.5.0-bin
checking for references to /build in /nix/store/lxmk8iq7bxl8cjkyikmqfapi7xgfmajz-pgcenter-0.5.0-bin...
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
/nix/store/lxmk8iq7bxl8cjkyikmqfapi7xgfmajz-pgcenter-0.5.0-bin
```

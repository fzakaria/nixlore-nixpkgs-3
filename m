From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tasknc: fix
Date: Wed, 20 Jun 2018 21:31:34 +0000
Message-ID: <42309.c398904148@nixpkgs.nixlore.dev>
In-Reply-To: <42309@nixpkgs.nixlore.dev>
References: <42309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42309#issuecomment-398904148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42309&attempt_id=696e0a8a-ce9a-431c-be34-a2702ff1561c)

Attempted: tasknc

Partial log (click to expand)
```
install -D -m644 config /nix/store/igrp3mr59slxnpqrw0xs0lg62y0zn1a0-tasknc-2017-05-15/share/tasknc/config
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/igrp3mr59slxnpqrw0xs0lg62y0zn1a0-tasknc-2017-05-15
shrinking /nix/store/igrp3mr59slxnpqrw0xs0lg62y0zn1a0-tasknc-2017-05-15/bin/.tasknc-wrapped
gzipping man pages under /nix/store/igrp3mr59slxnpqrw0xs0lg62y0zn1a0-tasknc-2017-05-15/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/igrp3mr59slxnpqrw0xs0lg62y0zn1a0-tasknc-2017-05-15/bin
patching script interpreter paths in /nix/store/igrp3mr59slxnpqrw0xs0lg62y0zn1a0-tasknc-2017-05-15
checking for references to /build in /nix/store/igrp3mr59slxnpqrw0xs0lg62y0zn1a0-tasknc-2017-05-15...
/nix/store/igrp3mr59slxnpqrw0xs0lg62y0zn1a0-tasknc-2017-05-15
```

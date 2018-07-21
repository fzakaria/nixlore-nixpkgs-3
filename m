From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passExtensions.pass-import: 2.2 -> 2.3
Date: Sat, 21 Jul 2018 20:46:59 +0000
Message-ID: <43918.c406822619@nixpkgs.nixlore.dev>
In-Reply-To: <43918@nixpkgs.nixlore.dev>
References: <43918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43918#issuecomment-406822619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43918&attempt_id=81b4d4ae-26d7-4cb6-aa31-cdfad2b0b49c)

Attempted: passExtensions.pass-import

Partial log (click to expand)
```
pass-import is installed succesfully

post-installation fixup
gzipping man pages under /nix/store/cmy0mizls1ndswg81fkj0k17w1wglqh7-pass-import-2.3/share/man/
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cmy0mizls1ndswg81fkj0k17w1wglqh7-pass-import-2.3/lib
patching script interpreter paths in /nix/store/cmy0mizls1ndswg81fkj0k17w1wglqh7-pass-import-2.3
/nix/store/cmy0mizls1ndswg81fkj0k17w1wglqh7-pass-import-2.3/lib/password-store/extensions/import.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/bash"
/nix/store/cmy0mizls1ndswg81fkj0k17w1wglqh7-pass-import-2.3/lib/password-store/import/import.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/a2d1mq4iiw7xj67z6zrq9vkhyibf44ca-python3-3.6.6-env/bin/python3"
/nix/store/cmy0mizls1ndswg81fkj0k17w1wglqh7-pass-import-2.3
```

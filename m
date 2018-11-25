From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroku: 7.16.0 -> 7.18.2
Date: Sun, 25 Nov 2018 09:20:22 +0000
Message-ID: <50096.c441426582@nixpkgs.nixlore.dev>
In-Reply-To: <50096@nixpkgs.nixlore.dev>
References: <50096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50096#issuecomment-441426582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50096&attempt_id=98e96f52-0bb9-4c4c-ba21-b724d8997ff8)

Attempted: heroku

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f2w1imgwy7q8y0kcv2nl9l9qyx4vyaz5-heroku-7.18.2/bin
patching script interpreter paths in /nix/store/f2w1imgwy7q8y0kcv2nl9l9qyx4vyaz5-heroku-7.18.2
/nix/store/f2w1imgwy7q8y0kcv2nl9l9qyx4vyaz5-heroku-7.18.2/share/heroku/bin/heroku: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/bash"
/nix/store/f2w1imgwy7q8y0kcv2nl9l9qyx4vyaz5-heroku-7.18.2/share/heroku/node_modules/heroku-cli-util/node_modules/opn/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/sh"
/nix/store/f2w1imgwy7q8y0kcv2nl9l9qyx4vyaz5-heroku-7.18.2/share/heroku/node_modules/opn/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/sh"
/nix/store/f2w1imgwy7q8y0kcv2nl9l9qyx4vyaz5-heroku-7.18.2/share/heroku/node_modules/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/sh"
/nix/store/f2w1imgwy7q8y0kcv2nl9l9qyx4vyaz5-heroku-7.18.2
```

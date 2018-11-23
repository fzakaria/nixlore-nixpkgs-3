From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urweb: 20170720 -> 20180616
Date: Fri, 23 Nov 2018 11:04:24 +0000
Message-ID: <50944.c441212678@nixpkgs.nixlore.dev>
In-Reply-To: <50944@nixpkgs.nixlore.dev>
References: <50944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50944#issuecomment-441212678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50944&attempt_id=89e3244d-f795-456b-a502-94d43b34951e)

Attempted: urweb

Partial log (click to expand)
```
/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/bash: ldconfig: command not found
make[2]: [Makefile:903: install-exec-local] Error 127 (ignored)
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-urweb-20180616.drv-0/urweb-20180616'
make[1]: Leaving directory '/private/tmp/nix-build-urweb-20180616.drv-0/urweb-20180616'
post-installation fixup
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ywqwyjz24bhvr9knsmr6mzxv9jvm3m8d-urweb-20180616/lib  /nix/store/ywqwyjz24bhvr9knsmr6mzxv9jvm3m8d-urweb-20180616/bin
patching script interpreter paths in /nix/store/ywqwyjz24bhvr9knsmr6mzxv9jvm3m8d-urweb-20180616
/nix/store/ywqwyjz24bhvr9knsmr6mzxv9jvm3m8d-urweb-20180616
```

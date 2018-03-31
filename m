From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grails: 3.3.2 -> 3.3.3
Date: Sat, 31 Mar 2018 15:00:23 +0000
Message-ID: <38230.c377698991@nixpkgs.nixlore.dev>
In-Reply-To: <38230@nixpkgs.nixlore.dev>
References: <38230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38230#issuecomment-377698991
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38230&attempt_id=7745a855-f162-40dd-ae46-508969bf5756)

Attempted: grails

Partial log (click to expand)
```
'./dist/grails-web-mvc-3.3.3.asc.sha1' -> '/nix/store/pf8d38r2gmngcp1p0nw263miim5zr2ib-grails-3.3.3/./dist/grails-web-mvc-3.3.3.asc.sha1'
'./dist/grails-gradle-plugin-3.3.3-sources.jar' -> '/nix/store/pf8d38r2gmngcp1p0nw263miim5zr2ib-grails-3.3.3/./dist/grails-gradle-plugin-3.3.3-sources.jar'
'./dist/grails-plugin-databinding-3.3.3-sources.asc.sha1' -> '/nix/store/pf8d38r2gmngcp1p0nw263miim5zr2ib-grails-3.3.3/./dist/grails-plugin-databinding-3.3.3-sources.asc.sha1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pf8d38r2gmngcp1p0nw263miim5zr2ib-grails-3.3.3
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pf8d38r2gmngcp1p0nw263miim5zr2ib-grails-3.3.3/lib  /nix/store/pf8d38r2gmngcp1p0nw263miim5zr2ib-grails-3.3.3/bin
patching script interpreter paths in /nix/store/pf8d38r2gmngcp1p0nw263miim5zr2ib-grails-3.3.3
/nix/store/pf8d38r2gmngcp1p0nw263miim5zr2ib-grails-3.3.3/bin/grails: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/pf8d38r2gmngcp1p0nw263miim5zr2ib-grails-3.3.3...
```

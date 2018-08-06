From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: symlink propagated docs
Date: Mon, 06 Aug 2018 18:24:51 +0000
Message-ID: <44558.c410804976@nixpkgs.nixlore.dev>
In-Reply-To: <44558@nixpkgs.nixlore.dev>
References: <44558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44558#issuecomment-410804976
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44558&attempt_id=be71a30c-4c94-4b48-99a2-1157b7cfb6eb)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/2z3038xm0kz0r1ssav33fv4hbv0pq7ng-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/2z3038xm0kz0r1ssav33fv4hbv0pq7ng-findutils-4.6.0/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/2z3038xm0kz0r1ssav33fv4hbv0pq7ng-findutils-4.6.0/libexec  /nix/store/2z3038xm0kz0r1ssav33fv4hbv0pq7ng-findutils-4.6.0/bin
checking for references to /build in /nix/store/2z3038xm0kz0r1ssav33fv4hbv0pq7ng-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/lsmsjzyh6vkxh5afgdcfan0xrchva1k1-findutils-4.6.0-info
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/lsmsjzyh6vkxh5afgdcfan0xrchva1k1-findutils-4.6.0-info...
building '/nix/store/2zh785n8svknm2vh18qqr5j8hc2w5xky-stdenv-linux.drv'...
/nix/store/n4rqswr3wxybl1blym288nvi6f2j7hhm-stdenv-linux
```

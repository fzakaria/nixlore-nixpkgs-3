From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] txt2man: 1.5.6 -> 1.6.0
Date: Thu, 29 Mar 2018 15:04:51 +0000
Message-ID: <38044.c377265372@nixpkgs.nixlore.dev>
In-Reply-To: <38044@nixpkgs.nixlore.dev>
References: <38044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38044#issuecomment-377265372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38044&attempt_id=cfd67a3d-bd3c-4f1f-8e03-bcefd34058fa)

Attempted: txt2man

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6bgz304lkcl5mb7wf645wzlnmwkr1193-txt2man-1.6.0
gzipping man pages under /nix/store/6bgz304lkcl5mb7wf645wzlnmwkr1193-txt2man-1.6.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6bgz304lkcl5mb7wf645wzlnmwkr1193-txt2man-1.6.0/bin
patching script interpreter paths in /nix/store/6bgz304lkcl5mb7wf645wzlnmwkr1193-txt2man-1.6.0
/nix/store/6bgz304lkcl5mb7wf645wzlnmwkr1193-txt2man-1.6.0/bin/txt2man: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/6bgz304lkcl5mb7wf645wzlnmwkr1193-txt2man-1.6.0/bin/bookman: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/6bgz304lkcl5mb7wf645wzlnmwkr1193-txt2man-1.6.0/bin/src2man: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/6bgz304lkcl5mb7wf645wzlnmwkr1193-txt2man-1.6.0...
/nix/store/6bgz304lkcl5mb7wf645wzlnmwkr1193-txt2man-1.6.0
```

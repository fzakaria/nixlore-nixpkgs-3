From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdman: 2017.04.02 -> 2018.03.11
Date: Fri, 30 Mar 2018 17:59:31 +0000
Message-ID: <38140.c377583610@nixpkgs.nixlore.dev>
In-Reply-To: <38140@nixpkgs.nixlore.dev>
References: <38140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38140#issuecomment-377583610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38140&attempt_id=f9fa4acf-f59b-444d-b15d-2db68d299d56)

Attempted: stdman

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash
Installing from ./man to /nix/store/m07ylsyppmaf8w9ykz43cb92aljaibkm-stdman-2018.03.11/share/man/man3
Done; it's advised to run 'sudo mandb' (GNU) or 'sudo makewhatis' (BSD) now.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m07ylsyppmaf8w9ykz43cb92aljaibkm-stdman-2018.03.11
gzipping man pages under /nix/store/m07ylsyppmaf8w9ykz43cb92aljaibkm-stdman-2018.03.11/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/m07ylsyppmaf8w9ykz43cb92aljaibkm-stdman-2018.03.11
checking for references to /build in /nix/store/m07ylsyppmaf8w9ykz43cb92aljaibkm-stdman-2018.03.11...
/nix/store/m07ylsyppmaf8w9ykz43cb92aljaibkm-stdman-2018.03.11
```

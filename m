From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss: 2018-01-05 -> 2018-04-05
Date: Wed, 11 Apr 2018 05:06:50 +0000
Message-ID: <38474.c380328574@nixpkgs.nixlore.dev>
In-Reply-To: <38474@nixpkgs.nixlore.dev>
References: <38474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38474#issuecomment-380328574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38474&attempt_id=41ca7e8e-c761-43e4-8f68-7b1854c5b39d)

Attempted: tt-rss

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ch93jhp5ky2fj57q446701gsh2lx5szh-tt-rss-2018-04-05
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ch93jhp5ky2fj57q446701gsh2lx5szh-tt-rss-2018-04-05/lib
patching script interpreter paths in /nix/store/ch93jhp5ky2fj57q446701gsh2lx5szh-tt-rss-2018-04-05
/nix/store/ch93jhp5ky2fj57q446701gsh2lx5szh-tt-rss-2018-04-05/utils/update-translations.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/ch93jhp5ky2fj57q446701gsh2lx5szh-tt-rss-2018-04-05/utils/regen_config_checks.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/ch93jhp5ky2fj57q446701gsh2lx5szh-tt-rss-2018-04-05/lib/dojo-src/rebuild-dojo.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ch93jhp5ky2fj57q446701gsh2lx5szh-tt-rss-2018-04-05...
/nix/store/ch93jhp5ky2fj57q446701gsh2lx5szh-tt-rss-2018-04-05
```

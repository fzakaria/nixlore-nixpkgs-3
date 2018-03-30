From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdman: 2017.04.02 -> 2018.03.11
Date: Fri, 30 Mar 2018 17:58:34 +0000
Message-ID: <38140.c377583383@nixpkgs.nixlore.dev>
In-Reply-To: <38140@nixpkgs.nixlore.dev>
References: <38140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38140#issuecomment-377583383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38140&attempt_id=3ffa497c-803e-4d05-a03d-603508e17f93)

Attempted: stdman

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash
Installing from ./man to /nix/store/giy2svligi0swhrpgdnmfzqg8fnh8xb1-stdman-2018.03.11/share/man/man3
Done; it's advised to run 'sudo mandb' (GNU) or 'sudo makewhatis' (BSD) now.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/giy2svligi0swhrpgdnmfzqg8fnh8xb1-stdman-2018.03.11
gzipping man pages under /nix/store/giy2svligi0swhrpgdnmfzqg8fnh8xb1-stdman-2018.03.11/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/giy2svligi0swhrpgdnmfzqg8fnh8xb1-stdman-2018.03.11
checking for references to /build in /nix/store/giy2svligi0swhrpgdnmfzqg8fnh8xb1-stdman-2018.03.11...
/nix/store/giy2svligi0swhrpgdnmfzqg8fnh8xb1-stdman-2018.03.11
```

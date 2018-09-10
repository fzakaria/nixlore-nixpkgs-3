From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: substitute paths in repo-add
Date: Mon, 10 Sep 2018 12:24:47 +0000
Message-ID: <46462.c419894132@nixpkgs.nixlore.dev>
In-Reply-To: <46462@nixpkgs.nixlore.dev>
References: <46462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46462#issuecomment-419894132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46462&attempt_id=7947d821-9b23-4122-8316-86a64d8beeb3)

Attempted: pacman

Partial log (click to expand)
```
shrinking /nix/store/i5qvmw5mq30lfhsq4gnfv8rh5yfdq63f-pacman-5.1.1/bin/testpkg
shrinking /nix/store/i5qvmw5mq30lfhsq4gnfv8rh5yfdq63f-pacman-5.1.1/bin/vercmp
shrinking /nix/store/i5qvmw5mq30lfhsq4gnfv8rh5yfdq63f-pacman-5.1.1/lib/libalpm.so.11.0.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i5qvmw5mq30lfhsq4gnfv8rh5yfdq63f-pacman-5.1.1/lib  /nix/store/i5qvmw5mq30lfhsq4gnfv8rh5yfdq63f-pacman-5.1.1/bin
patching script interpreter paths in /nix/store/i5qvmw5mq30lfhsq4gnfv8rh5yfdq63f-pacman-5.1.1
/nix/store/i5qvmw5mq30lfhsq4gnfv8rh5yfdq63f-pacman-5.1.1/bin/makepkg-template: interpreter directive changed from "/usr/bin/perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
/nix/store/i5qvmw5mq30lfhsq4gnfv8rh5yfdq63f-pacman-5.1.1/share/makepkg/lint_config.sh: interpreter directive changed from "/usr/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/i5qvmw5mq30lfhsq4gnfv8rh5yfdq63f-pacman-5.1.1...
/nix/store/i5qvmw5mq30lfhsq4gnfv8rh5yfdq63f-pacman-5.1.1
```

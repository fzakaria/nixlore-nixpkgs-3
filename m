From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.24 -> 1.8.25
Date: Tue, 04 Sep 2018 19:59:41 +0000
Message-ID: <46057.c418498502@nixpkgs.nixlore.dev>
In-Reply-To: <46057@nixpkgs.nixlore.dev>
References: <46057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46057#issuecomment-418498502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46057&attempt_id=3c28dbd2-65a0-4384-8c08-3f47fbcec87d)

Attempted: sudo

Partial log (click to expand)
```
shrinking /nix/store/91m7xwinh9xypxld43yz1aihikv949af-sudo-1.8.25/libexec/sudo/sudoers.so
shrinking /nix/store/91m7xwinh9xypxld43yz1aihikv949af-sudo-1.8.25/libexec/sudo/group_file.so
shrinking /nix/store/91m7xwinh9xypxld43yz1aihikv949af-sudo-1.8.25/libexec/sudo/libsudo_util.so.0.0.0
gzipping man pages under /nix/store/91m7xwinh9xypxld43yz1aihikv949af-sudo-1.8.25/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/91m7xwinh9xypxld43yz1aihikv949af-sudo-1.8.25/libexec  /nix/store/91m7xwinh9xypxld43yz1aihikv949af-sudo-1.8.25/bin  /nix/store/91m7xwinh9xypxld43yz1aihikv949af-sudo-1.8.25/sbin
patching script interpreter paths in /nix/store/91m7xwinh9xypxld43yz1aihikv949af-sudo-1.8.25
checking for references to /build in /nix/store/91m7xwinh9xypxld43yz1aihikv949af-sudo-1.8.25...
moving /nix/store/91m7xwinh9xypxld43yz1aihikv949af-sudo-1.8.25/sbin/* to /nix/store/91m7xwinh9xypxld43yz1aihikv949af-sudo-1.8.25/bin
/nix/store/91m7xwinh9xypxld43yz1aihikv949af-sudo-1.8.25
```

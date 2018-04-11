From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: 3.2 -> 3.3
Date: Wed, 11 Apr 2018 07:59:15 +0000
Message-ID: <38735.c380363219@nixpkgs.nixlore.dev>
In-Reply-To: <38735@nixpkgs.nixlore.dev>
References: <38735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38735#issuecomment-380363219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38735&attempt_id=0acdb513-8f67-4a3f-a16b-0c1a3cb36d6f)

Attempted: chrony

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/d5v3k2h8rdhxzyg4my66nrr0zhdhzvaw-chrony-3.3
shrinking /nix/store/d5v3k2h8rdhxzyg4my66nrr0zhdhzvaw-chrony-3.3/bin/chronyc
shrinking /nix/store/d5v3k2h8rdhxzyg4my66nrr0zhdhzvaw-chrony-3.3/sbin/chronyd
gzipping man pages under /nix/store/d5v3k2h8rdhxzyg4my66nrr0zhdhzvaw-chrony-3.3/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d5v3k2h8rdhxzyg4my66nrr0zhdhzvaw-chrony-3.3/bin  /nix/store/d5v3k2h8rdhxzyg4my66nrr0zhdhzvaw-chrony-3.3/sbin
patching script interpreter paths in /nix/store/d5v3k2h8rdhxzyg4my66nrr0zhdhzvaw-chrony-3.3
checking for references to /tmp/nix-build-chrony-3.3.drv-0 in /nix/store/d5v3k2h8rdhxzyg4my66nrr0zhdhzvaw-chrony-3.3...
moving /nix/store/d5v3k2h8rdhxzyg4my66nrr0zhdhzvaw-chrony-3.3/sbin/* to /nix/store/d5v3k2h8rdhxzyg4my66nrr0zhdhzvaw-chrony-3.3/bin
/nix/store/d5v3k2h8rdhxzyg4my66nrr0zhdhzvaw-chrony-3.3
```

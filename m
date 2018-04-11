From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14 -> 1.14.1
Date: Wed, 11 Apr 2018 15:39:38 +0000
Message-ID: <38732.c380498253@nixpkgs.nixlore.dev>
In-Reply-To: <38732@nixpkgs.nixlore.dev>
References: <38732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38732#issuecomment-380498253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38732&attempt_id=20d27f86-7c07-4b23-84ab-e21a3d79f0ea)

Attempted: gdbm

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-gdbm-1.14.1.drv-0/gdbm-1.14.1'
make[1]: Leaving directory '/private/tmp/nix-build-gdbm-1.14.1.drv-0/gdbm-1.14.1'
post-installation fixup
gzipping man pages under /nix/store/33pspxxdp0jc0q1hd4k629mpxi39f4f4-gdbm-1.14.1/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/33pspxxdp0jc0q1hd4k629mpxi39f4f4-gdbm-1.14.1/lib  /nix/store/33pspxxdp0jc0q1hd4k629mpxi39f4f4-gdbm-1.14.1/bin
patching script interpreter paths in /nix/store/33pspxxdp0jc0q1hd4k629mpxi39f4f4-gdbm-1.14.1
/nix/store/33pspxxdp0jc0q1hd4k629mpxi39f4f4-gdbm-1.14.1
```

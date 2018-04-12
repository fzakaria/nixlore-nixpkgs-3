From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipset: 6.36 -> 6.38
Date: Thu, 12 Apr 2018 13:48:10 +0000
Message-ID: <38845.c380811203@nixpkgs.nixlore.dev>
In-Reply-To: <38845@nixpkgs.nixlore.dev>
References: <38845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38845#issuecomment-380811203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38845&attempt_id=2d72e606-7f15-494a-ba67-b6460897cf60)

Attempted: ipset

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ln30xnb0b5xi221a13sv48b1z46shmaz-ipset-6.38
shrinking /nix/store/ln30xnb0b5xi221a13sv48b1z46shmaz-ipset-6.38/sbin/ipset
shrinking /nix/store/ln30xnb0b5xi221a13sv48b1z46shmaz-ipset-6.38/lib/libipset.so.11.1.0
gzipping man pages under /nix/store/ln30xnb0b5xi221a13sv48b1z46shmaz-ipset-6.38/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ln30xnb0b5xi221a13sv48b1z46shmaz-ipset-6.38/lib  /nix/store/ln30xnb0b5xi221a13sv48b1z46shmaz-ipset-6.38/sbin
patching script interpreter paths in /nix/store/ln30xnb0b5xi221a13sv48b1z46shmaz-ipset-6.38
checking for references to /build in /nix/store/ln30xnb0b5xi221a13sv48b1z46shmaz-ipset-6.38...
moving /nix/store/ln30xnb0b5xi221a13sv48b1z46shmaz-ipset-6.38/sbin/* to /nix/store/ln30xnb0b5xi221a13sv48b1z46shmaz-ipset-6.38/bin
/nix/store/ln30xnb0b5xi221a13sv48b1z46shmaz-ipset-6.38
```

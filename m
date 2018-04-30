From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encfs: 1.9.4 -> 1.9.5
Date: Mon, 30 Apr 2018 23:36:04 +0000
Message-ID: <39772.c385559694@nixpkgs.nixlore.dev>
In-Reply-To: <39772@nixpkgs.nixlore.dev>
References: <39772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39772#issuecomment-385559694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39772&attempt_id=2bf2df5a-aabd-404e-aac8-1b9620c0a6c3)

Attempted: encfs

Partial log (click to expand)
```
shrinking /nix/store/m3051cys67vl9faacxj26vmvvfk5ilvm-encfs-1.9.5/bin/encfsctl
shrinking /nix/store/m3051cys67vl9faacxj26vmvvfk5ilvm-encfs-1.9.5/bin/encfs
shrinking /nix/store/m3051cys67vl9faacxj26vmvvfk5ilvm-encfs-1.9.5/lib/libencfs.so.1.9.5
gzipping man pages under /nix/store/m3051cys67vl9faacxj26vmvvfk5ilvm-encfs-1.9.5/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m3051cys67vl9faacxj26vmvvfk5ilvm-encfs-1.9.5/lib  /nix/store/m3051cys67vl9faacxj26vmvvfk5ilvm-encfs-1.9.5/bin
patching script interpreter paths in /nix/store/m3051cys67vl9faacxj26vmvvfk5ilvm-encfs-1.9.5
/nix/store/m3051cys67vl9faacxj26vmvvfk5ilvm-encfs-1.9.5/bin/encfssh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/m3051cys67vl9faacxj26vmvvfk5ilvm-encfs-1.9.5...
/nix/store/m3051cys67vl9faacxj26vmvvfk5ilvm-encfs-1.9.5
```

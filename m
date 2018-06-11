From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Mon, 11 Jun 2018 00:21:22 +0000
Message-ID: <41723.c396093894@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-396093894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41723&attempt_id=9aa7e329-f6e5-493c-b9ae-c0985bec0225)

Attempted: gnome3.gnome-disk-utility

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xpbavzgk2rv3kwg2ahdg6zdhfyw5n2ml-gnome-disk-utility-3.28.3
shrinking /nix/store/xpbavzgk2rv3kwg2ahdg6zdhfyw5n2ml-gnome-disk-utility-3.28.3/libexec/.gsd-disk-utility-notify-wrapped
shrinking /nix/store/xpbavzgk2rv3kwg2ahdg6zdhfyw5n2ml-gnome-disk-utility-3.28.3/bin/.gnome-disks-wrapped
shrinking /nix/store/xpbavzgk2rv3kwg2ahdg6zdhfyw5n2ml-gnome-disk-utility-3.28.3/bin/.gnome-disk-image-mounter-wrapped
gzipping man pages under /nix/store/xpbavzgk2rv3kwg2ahdg6zdhfyw5n2ml-gnome-disk-utility-3.28.3/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xpbavzgk2rv3kwg2ahdg6zdhfyw5n2ml-gnome-disk-utility-3.28.3/libexec  /nix/store/xpbavzgk2rv3kwg2ahdg6zdhfyw5n2ml-gnome-disk-utility-3.28.3/bin
patching script interpreter paths in /nix/store/xpbavzgk2rv3kwg2ahdg6zdhfyw5n2ml-gnome-disk-utility-3.28.3
checking for references to /build in /nix/store/xpbavzgk2rv3kwg2ahdg6zdhfyw5n2ml-gnome-disk-utility-3.28.3...
/nix/store/xpbavzgk2rv3kwg2ahdg6zdhfyw5n2ml-gnome-disk-utility-3.28.3
```

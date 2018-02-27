From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.70 -> 1.00.80
Date: Tue, 27 Feb 2018 03:09:23 +0000
Message-ID: <35712.c368732189@nixpkgs.nixlore.dev>
In-Reply-To: <35712@nixpkgs.nixlore.dev>
References: <35712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35712#issuecomment-368732189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35712&attempt_id=77d8b01a-3daa-49c1-951d-c23ac4d40bf4)

Partial log (click to expand)
```
shrinking /nix/store/s2vmkgz7zfs70ckw2y2vqpcj79mimra2-freetds-1.00.80/bin/tdspool
shrinking /nix/store/s2vmkgz7zfs70ckw2y2vqpcj79mimra2-freetds-1.00.80/lib/libsybdb.so.5.1.0
shrinking /nix/store/s2vmkgz7zfs70ckw2y2vqpcj79mimra2-freetds-1.00.80/lib/libct.so.4.0.0
gzipping man pages under /nix/store/s2vmkgz7zfs70ckw2y2vqpcj79mimra2-freetds-1.00.80/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s2vmkgz7zfs70ckw2y2vqpcj79mimra2-freetds-1.00.80/lib  /nix/store/s2vmkgz7zfs70ckw2y2vqpcj79mimra2-freetds-1.00.80/bin
patching script interpreter paths in /nix/store/s2vmkgz7zfs70ckw2y2vqpcj79mimra2-freetds-1.00.80
/nix/store/s2vmkgz7zfs70ckw2y2vqpcj79mimra2-freetds-1.00.80/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/s2vmkgz7zfs70ckw2y2vqpcj79mimra2-freetds-1.00.80...
/nix/store/s2vmkgz7zfs70ckw2y2vqpcj79mimra2-freetds-1.00.80
```

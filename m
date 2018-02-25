From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Modify ceph package so that it compiles and runs fine on nixos
Date: Sun, 25 Feb 2018 20:01:08 +0000
Message-ID: <35479.c368339601@nixpkgs.nixlore.dev>
In-Reply-To: <35479@nixpkgs.nixlore.dev>
References: <35479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35479#issuecomment-368339601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35479&attempt_id=fccf8fc5-ed05-4995-9890-4d20065b4523)

Partial log (click to expand)
```
/nix/store/parasgpqbahfvzwv87l1fhxl72xxq37s-zfs-user-0.7.6-lib/libexec/zfs/zpool.d/encdev: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/parasgpqbahfvzwv87l1fhxl72xxq37s-zfs-user-0.7.6-lib/libexec/zfs/zpool.d/enc: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/parasgpqbahfvzwv87l1fhxl72xxq37s-zfs-user-0.7.6-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/k4qv8i2cilbx10fdw4xrly3xpyzjfjxn-zfs-user-0.7.6-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k4qv8i2cilbx10fdw4xrly3xpyzjfjxn-zfs-user-0.7.6-dev/lib
patching script interpreter paths in /nix/store/k4qv8i2cilbx10fdw4xrly3xpyzjfjxn-zfs-user-0.7.6-dev
checking for references to /build in /nix/store/k4qv8i2cilbx10fdw4xrly3xpyzjfjxn-zfs-user-0.7.6-dev...
cannot build derivation '/nix/store/iwhwz8212q22ksisiahfamg6l28ghz4d-ceph-12.2.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/iwhwz8212q22ksisiahfamg6l28ghz4d-ceph-12.2.2.drv' failed
```

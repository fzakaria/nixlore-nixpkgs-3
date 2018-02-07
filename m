From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs, spl: 0.7.5 -> 0.7.6
Date: Wed, 07 Feb 2018 22:11:06 +0000
Message-ID: <34713.c363928225@nixpkgs.nixlore.dev>
In-Reply-To: <34713@nixpkgs.nixlore.dev>
References: <34713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34713#issuecomment-363928225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34713&attempt_id=75eaf546-c26f-4852-a42f-f57d90b2b3e7)

Partial log (click to expand)
```
 /nix/store/6m7ldqalxz3818rzc557zh17szy6bqf6-coreutils-8.29/bin/install -c -m 644 zfs.release zfs_config.h module/Module.symvers '/nix/store/fngi7qzd1kdd99crwz2iqcl6i6wj2iay-zfs-kernel-0.7.6-4.15.1/zfs-0.7.6/4.15.1'
make[2]: Leaving directory '/tmp/nix-build-zfs-kernel-0.7.6-4.15.1.drv-0/source'
make[1]: Leaving directory '/tmp/nix-build-zfs-kernel-0.7.6-4.15.1.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fngi7qzd1kdd99crwz2iqcl6i6wj2iay-zfs-kernel-0.7.6-4.15.1
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fngi7qzd1kdd99crwz2iqcl6i6wj2iay-zfs-kernel-0.7.6-4.15.1/lib  /nix/store/fngi7qzd1kdd99crwz2iqcl6i6wj2iay-zfs-kernel-0.7.6-4.15.1/libexec 
patching script interpreter paths in /nix/store/fngi7qzd1kdd99crwz2iqcl6i6wj2iay-zfs-kernel-0.7.6-4.15.1
checking for references to /tmp/nix-build-zfs-kernel-0.7.6-4.15.1.drv-0 in /nix/store/fngi7qzd1kdd99crwz2iqcl6i6wj2iay-zfs-kernel-0.7.6-4.15.1...
/nix/store/fngi7qzd1kdd99crwz2iqcl6i6wj2iay-zfs-kernel-0.7.6-4.15.1
```

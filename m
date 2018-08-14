From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.zfsUnstable: 2018-05-22 -> 2018-08-13
Date: Tue, 14 Aug 2018 06:12:51 +0000
Message-ID: <45012.c412765398@nixpkgs.nixlore.dev>
In-Reply-To: <45012@nixpkgs.nixlore.dev>
References: <45012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45012#issuecomment-412765398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45012&attempt_id=f310a187-af2d-42e9-9536-05464650a33d)

Attempted: linuxPackages.zfsUnstable

Partial log (click to expand)
```
make[3]: Leaving directory '/build/source'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0q985v7nrvm3zjfdqhcdm0nlw7w84xyh-zfs-kernel-2018-08-13-4.14.62
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0q985v7nrvm3zjfdqhcdm0nlw7w84xyh-zfs-kernel-2018-08-13-4.14.62/lib
patching script interpreter paths in /nix/store/0q985v7nrvm3zjfdqhcdm0nlw7w84xyh-zfs-kernel-2018-08-13-4.14.62
checking for references to /build in /nix/store/0q985v7nrvm3zjfdqhcdm0nlw7w84xyh-zfs-kernel-2018-08-13-4.14.62...
/nix/store/0q985v7nrvm3zjfdqhcdm0nlw7w84xyh-zfs-kernel-2018-08-13-4.14.62
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs_1_8: Init at 1.8.0 (was: openafs: 1.6.22.3 -> 1.8.0)
Date: Mon, 18 Jun 2018 19:44:42 +0000
Message-ID: <41889.c398172383@nixpkgs.nixlore.dev>
In-Reply-To: <41889@nixpkgs.nixlore.dev>
References: <41889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41889#issuecomment-398172383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41889&attempt_id=b0dbbfea-5d86-4bfb-9678-2078391be382)

Attempted: linuxPackages.openafs

Partial log (click to expand)
```
make[2]: Leaving directory '/build/openafs-1.8.0'
make[1]: Leaving directory '/build/openafs-1.8.0'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m7nv7x2l7frz6vnlc2cffi6bgjxxzijq-openafs-1.8.0-4.14.50
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m7nv7x2l7frz6vnlc2cffi6bgjxxzijq-openafs-1.8.0-4.14.50/lib
patching script interpreter paths in /nix/store/m7nv7x2l7frz6vnlc2cffi6bgjxxzijq-openafs-1.8.0-4.14.50
checking for references to /build in /nix/store/m7nv7x2l7frz6vnlc2cffi6bgjxxzijq-openafs-1.8.0-4.14.50...
/nix/store/m7nv7x2l7frz6vnlc2cffi6bgjxxzijq-openafs-1.8.0-4.14.50
```

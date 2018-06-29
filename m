From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs_1_8: Init at 1.8.0 (was: openafs: 1.6.22.3 -> 1.8.0)
Date: Fri, 29 Jun 2018 22:25:24 +0000
Message-ID: <41889.c401488889@nixpkgs.nixlore.dev>
In-Reply-To: <41889@nixpkgs.nixlore.dev>
References: <41889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41889#issuecomment-401488889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41889&attempt_id=c7c2d29e-05d2-46b4-ae9a-9b2999181882)

Attempted: linuxPackages.openafs_1_8

Partial log (click to expand)
```
make[2]: Leaving directory '/build/openafs-1.8.0'
make[1]: Leaving directory '/build/openafs-1.8.0'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9h903zcpa6an1651dirxs54h521lk595-openafs-1.8.0-4.14.52
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9h903zcpa6an1651dirxs54h521lk595-openafs-1.8.0-4.14.52/lib
patching script interpreter paths in /nix/store/9h903zcpa6an1651dirxs54h521lk595-openafs-1.8.0-4.14.52
checking for references to /build in /nix/store/9h903zcpa6an1651dirxs54h521lk595-openafs-1.8.0-4.14.52...
/nix/store/9h903zcpa6an1651dirxs54h521lk595-openafs-1.8.0-4.14.52
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-unstable: 2018-09-02 -> 0.8.0-rc1
Date: Sat, 15 Sep 2018 00:33:32 +0000
Message-ID: <46543.c421516924@nixpkgs.nixlore.dev>
In-Reply-To: <46543@nixpkgs.nixlore.dev>
References: <46543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46543#issuecomment-421516924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46543&attempt_id=e7e424b3-d7a5-42d7-9890-8fbd74a11b72)

Attempted: linuxPackages_latest.zfsUnstable

Partial log (click to expand)
```
make[3]: Leaving directory '/build/source'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k72mmszl05shj998wimx862ck5xjffgl-zfs-kernel-0.8.0-rc1-4.18.7
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k72mmszl05shj998wimx862ck5xjffgl-zfs-kernel-0.8.0-rc1-4.18.7/lib
patching script interpreter paths in /nix/store/k72mmszl05shj998wimx862ck5xjffgl-zfs-kernel-0.8.0-rc1-4.18.7
checking for references to /build in /nix/store/k72mmszl05shj998wimx862ck5xjffgl-zfs-kernel-0.8.0-rc1-4.18.7...
/nix/store/k72mmszl05shj998wimx862ck5xjffgl-zfs-kernel-0.8.0-rc1-4.18.7
```

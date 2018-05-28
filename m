From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spl, zfs: 0.7.8 -> 0.7.9, unstable to latest
Date: Mon, 28 May 2018 20:04:12 +0000
Message-ID: <41093.c392595551@nixpkgs.nixlore.dev>
In-Reply-To: <41093@nixpkgs.nixlore.dev>
References: <41093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41093#issuecomment-392595551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41093&attempt_id=ea46499f-645a-4ac8-9e1d-604b7f56f06f)

Attempted: linuxPackages.zfs, linuxPackages.zfsUnstable

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/acyxrbd38ppsckpyzhi7p02mp67swlfz-zfs-kernel-2018-05-22-4.14.44
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/acyxrbd38ppsckpyzhi7p02mp67swlfz-zfs-kernel-2018-05-22-4.14.44/lib  /nix/store/acyxrbd38ppsckpyzhi7p02mp67swlfz-zfs-kernel-2018-05-22-4.14.44/libexec
patching script interpreter paths in /nix/store/acyxrbd38ppsckpyzhi7p02mp67swlfz-zfs-kernel-2018-05-22-4.14.44
checking for references to /build in /nix/store/acyxrbd38ppsckpyzhi7p02mp67swlfz-zfs-kernel-2018-05-22-4.14.44...
/nix/store/g3y7v2xbw51ldg4l3js2izzprx4y2lsp-zfs-kernel-0.7.9-4.14.44
/nix/store/acyxrbd38ppsckpyzhi7p02mp67swlfz-zfs-kernel-2018-05-22-4.14.44
```

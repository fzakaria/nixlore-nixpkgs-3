From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix substitution of /bin/rm
Date: Wed, 13 Jun 2018 17:37:21 +0000
Message-ID: <41930.c397023001@nixpkgs.nixlore.dev>
In-Reply-To: <41930@nixpkgs.nixlore.dev>
References: <41930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41930#issuecomment-397023001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41930&attempt_id=bcd1131d-a726-4a55-ad40-a19556e7b0e5)

Attempted: linuxPackages.zfsStable, linuxPackages.zfsUnstable

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kmd02rsaal0asavi1dyk63srh8771gbk-zfs-kernel-2018-05-22-4.14.49
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kmd02rsaal0asavi1dyk63srh8771gbk-zfs-kernel-2018-05-22-4.14.49/lib  /nix/store/kmd02rsaal0asavi1dyk63srh8771gbk-zfs-kernel-2018-05-22-4.14.49/libexec
patching script interpreter paths in /nix/store/kmd02rsaal0asavi1dyk63srh8771gbk-zfs-kernel-2018-05-22-4.14.49
checking for references to /build in /nix/store/kmd02rsaal0asavi1dyk63srh8771gbk-zfs-kernel-2018-05-22-4.14.49...
/nix/store/9ag9hk24i4inm0ia1bk2x0ci2pajig8k-zfs-kernel-0.7.9-4.14.49
/nix/store/kmd02rsaal0asavi1dyk63srh8771gbk-zfs-kernel-2018-05-22-4.14.49
```

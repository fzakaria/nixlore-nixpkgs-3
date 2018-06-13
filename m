From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix substitution of /bin/rm
Date: Wed, 13 Jun 2018 17:31:28 +0000
Message-ID: <41930.c397021244@nixpkgs.nixlore.dev>
In-Reply-To: <41930@nixpkgs.nixlore.dev>
References: <41930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41930#issuecomment-397021244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41930&attempt_id=d9faadd0-95f0-4d41-99bb-5a98f753778a)

Attempted: linuxPackages.zfsStable, linuxPackages.zfsUnstable

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/765wsxr6vs16kkhkbxzax3010r4v6xgx-zfs-kernel-2018-05-22-4.14.49
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/765wsxr6vs16kkhkbxzax3010r4v6xgx-zfs-kernel-2018-05-22-4.14.49/lib  /nix/store/765wsxr6vs16kkhkbxzax3010r4v6xgx-zfs-kernel-2018-05-22-4.14.49/libexec
patching script interpreter paths in /nix/store/765wsxr6vs16kkhkbxzax3010r4v6xgx-zfs-kernel-2018-05-22-4.14.49
checking for references to /build in /nix/store/765wsxr6vs16kkhkbxzax3010r4v6xgx-zfs-kernel-2018-05-22-4.14.49...
/nix/store/4rrwpbb96ydq2k0gcx3g6aap1r8rlanp-zfs-kernel-0.7.9-4.14.49
/nix/store/765wsxr6vs16kkhkbxzax3010r4v6xgx-zfs-kernel-2018-05-22-4.14.49
```

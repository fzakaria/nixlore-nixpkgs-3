From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix substitution of /bin/rm
Date: Wed, 13 Jun 2018 15:55:08 +0000
Message-ID: <41930.c396989994@nixpkgs.nixlore.dev>
In-Reply-To: <41930@nixpkgs.nixlore.dev>
References: <41930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41930#issuecomment-396989994
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41930&attempt_id=b917527d-b3c6-4a6e-b147-88c095702d72)

Attempted: zfs

Partial log (click to expand)
```
shrinking /nix/store/dqh4jx9nqqfv2l62ny8da7aw1m43rbbi-zfs-user-0.7.9-lib/lib/libzfs.so.2.0.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dqh4jx9nqqfv2l62ny8da7aw1m43rbbi-zfs-user-0.7.9-lib/lib
patching script interpreter paths in /nix/store/dqh4jx9nqqfv2l62ny8da7aw1m43rbbi-zfs-user-0.7.9-lib
checking for references to /build in /nix/store/dqh4jx9nqqfv2l62ny8da7aw1m43rbbi-zfs-user-0.7.9-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/mvv96i0z7i4pw5ni71nhb5913295a9mq-zfs-user-0.7.9-dev
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mvv96i0z7i4pw5ni71nhb5913295a9mq-zfs-user-0.7.9-dev/lib
patching script interpreter paths in /nix/store/mvv96i0z7i4pw5ni71nhb5913295a9mq-zfs-user-0.7.9-dev
checking for references to /build in /nix/store/mvv96i0z7i4pw5ni71nhb5913295a9mq-zfs-user-0.7.9-dev...
```

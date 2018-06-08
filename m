From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.11.1 -> 2.12.0
Date: Fri, 08 Jun 2018 12:10:13 +0000
Message-ID: <41678.c395741741@nixpkgs.nixlore.dev>
In-Reply-To: <41678@nixpkgs.nixlore.dev>
References: <41678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41678#issuecomment-395741741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41678&attempt_id=b524c704-dc47-47c9-b6fe-f1896a25b927)

Attempted: librealsense

Partial log (click to expand)
```
ldconfig: Can't create temporary cache file /nix/store/pr73kx0cdszbv9iw49g8dzi0nqxfjbx2-glibc-2.27/etc/ld.so.cache~: Permission denied
-- Installing: /nix/store/0n3rnsm4f8sg74nrbpyp6kq9da7rrg9p-librealsense-2.12.0/lib/librealsense-file.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0n3rnsm4f8sg74nrbpyp6kq9da7rrg9p-librealsense-2.12.0
shrinking /nix/store/0n3rnsm4f8sg74nrbpyp6kq9da7rrg9p-librealsense-2.12.0/lib/librealsense2.so.2.12.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0n3rnsm4f8sg74nrbpyp6kq9da7rrg9p-librealsense-2.12.0/lib
patching script interpreter paths in /nix/store/0n3rnsm4f8sg74nrbpyp6kq9da7rrg9p-librealsense-2.12.0
checking for references to /build in /nix/store/0n3rnsm4f8sg74nrbpyp6kq9da7rrg9p-librealsense-2.12.0...
/nix/store/0n3rnsm4f8sg74nrbpyp6kq9da7rrg9p-librealsense-2.12.0
```

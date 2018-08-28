From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix w/musl, __GNUC_PREREQ is glibc-ism
Date: Tue, 28 Aug 2018 12:06:06 +0000
Message-ID: <45703.c416559536@nixpkgs.nixlore.dev>
In-Reply-To: <45703@nixpkgs.nixlore.dev>
References: <45703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45703#issuecomment-416559536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45703&attempt_id=3c0988f5-8974-46fb-ba95-f3c348cbb3cb)

Attempted: e2fsprogs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6ykaw09b6qab8x01xsac3bz73136rlys-e2fsprogs-1.44.4-man
gzipping man pages under /nix/store/6ykaw09b6qab8x01xsac3bz73136rlys-e2fsprogs-1.44.4-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6ykaw09b6qab8x01xsac3bz73136rlys-e2fsprogs-1.44.4-man
checking for references to /build in /nix/store/6ykaw09b6qab8x01xsac3bz73136rlys-e2fsprogs-1.44.4-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/vm1ik4bwj8412hqlnswmz9nr7fva5c8z-e2fsprogs-1.44.4-info
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vm1ik4bwj8412hqlnswmz9nr7fva5c8z-e2fsprogs-1.44.4-info
checking for references to /build in /nix/store/vm1ik4bwj8412hqlnswmz9nr7fva5c8z-e2fsprogs-1.44.4-info...
/nix/store/hpqgvyhs8bhifaip3k2lygrjkihj8lz0-e2fsprogs-1.44.4-bin
```

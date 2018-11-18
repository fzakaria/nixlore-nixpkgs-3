From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davfs2: 1.5.3 -> 1.5.4
Date: Sun, 18 Nov 2018 04:51:18 +0000
Message-ID: <50540.c439667691@nixpkgs.nixlore.dev>
In-Reply-To: <50540@nixpkgs.nixlore.dev>
References: <50540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50540#issuecomment-439667691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50540&attempt_id=4925f21a-9452-4719-bc26-e8056cf77cd1)

Attempted: davfs2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vkpz3rqzih5n188brc1hkqf5f54ph9ma-davfs2-1.5.4
shrinking /nix/store/vkpz3rqzih5n188brc1hkqf5f54ph9ma-davfs2-1.5.4/sbin/umount.davfs
shrinking /nix/store/vkpz3rqzih5n188brc1hkqf5f54ph9ma-davfs2-1.5.4/sbin/mount.davfs
gzipping man pages under /nix/store/vkpz3rqzih5n188brc1hkqf5f54ph9ma-davfs2-1.5.4/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vkpz3rqzih5n188brc1hkqf5f54ph9ma-davfs2-1.5.4/sbin
patching script interpreter paths in /nix/store/vkpz3rqzih5n188brc1hkqf5f54ph9ma-davfs2-1.5.4
checking for references to /build in /nix/store/vkpz3rqzih5n188brc1hkqf5f54ph9ma-davfs2-1.5.4...
moving /nix/store/vkpz3rqzih5n188brc1hkqf5f54ph9ma-davfs2-1.5.4/sbin/* to /nix/store/vkpz3rqzih5n188brc1hkqf5f54ph9ma-davfs2-1.5.4/bin
/nix/store/vkpz3rqzih5n188brc1hkqf5f54ph9ma-davfs2-1.5.4
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davfs2: 1.5.3 -> 1.5.4
Date: Sun, 18 Nov 2018 04:51:38 +0000
Message-ID: <50540.c439667701@nixpkgs.nixlore.dev>
In-Reply-To: <50540@nixpkgs.nixlore.dev>
References: <50540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50540#issuecomment-439667701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50540&attempt_id=bcd363aa-c9e4-4f78-bd72-b675faa0e2f4)

Attempted: davfs2

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vc2418b6klix0apk3wbcnqn4a0zixb3d-davfs2-1.5.4
shrinking /nix/store/vc2418b6klix0apk3wbcnqn4a0zixb3d-davfs2-1.5.4/sbin/umount.davfs
shrinking /nix/store/vc2418b6klix0apk3wbcnqn4a0zixb3d-davfs2-1.5.4/sbin/mount.davfs
gzipping man pages under /nix/store/vc2418b6klix0apk3wbcnqn4a0zixb3d-davfs2-1.5.4/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vc2418b6klix0apk3wbcnqn4a0zixb3d-davfs2-1.5.4/sbin
patching script interpreter paths in /nix/store/vc2418b6klix0apk3wbcnqn4a0zixb3d-davfs2-1.5.4
checking for references to /build in /nix/store/vc2418b6klix0apk3wbcnqn4a0zixb3d-davfs2-1.5.4...
moving /nix/store/vc2418b6klix0apk3wbcnqn4a0zixb3d-davfs2-1.5.4/sbin/* to /nix/store/vc2418b6klix0apk3wbcnqn4a0zixb3d-davfs2-1.5.4/bin
```

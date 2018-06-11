From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgtop: fix darwin build
Date: Mon, 11 Jun 2018 10:33:01 +0000
Message-ID: <41827.c396198570@nixpkgs.nixlore.dev>
In-Reply-To: <41827@nixpkgs.nixlore.dev>
References: <41827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41827#issuecomment-396198570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41827&attempt_id=7c79d98e-d572-4228-a81f-abae37073b49)

Attempted: libgtop

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Removing /nix/store/kddsx0nwpzgr9kvpxnrnhk507k76fwdd-libgtop-2.38.0/share/gtk-doc
rmdir: failed to remove '/nix/store/kddsx0nwpzgr9kvpxnrnhk507k76fwdd-libgtop-2.38.0/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/kddsx0nwpzgr9kvpxnrnhk507k76fwdd-libgtop-2.38.0
shrinking /nix/store/kddsx0nwpzgr9kvpxnrnhk507k76fwdd-libgtop-2.38.0/lib/libgtop-2.0.so.11.0.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kddsx0nwpzgr9kvpxnrnhk507k76fwdd-libgtop-2.38.0/lib
patching script interpreter paths in /nix/store/kddsx0nwpzgr9kvpxnrnhk507k76fwdd-libgtop-2.38.0
checking for references to /build in /nix/store/kddsx0nwpzgr9kvpxnrnhk507k76fwdd-libgtop-2.38.0...
```

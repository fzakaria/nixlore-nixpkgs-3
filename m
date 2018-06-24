From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.libfm-qt: 0.12.0 -> 0.13.1
Date: Sun, 24 Jun 2018 05:38:45 +0000
Message-ID: <42495.c399731098@nixpkgs.nixlore.dev>
In-Reply-To: <42495@nixpkgs.nixlore.dev>
References: <42495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42495#issuecomment-399731098
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42495&attempt_id=effa799f-2e3c-4beb-aa28-7925ab61697c)

Attempted: lxqt.libfm-qt

Partial log (click to expand)
```
-- Installing: /nix/store/j3k46ff4i767vxiajc1dy41fd5smdqid-libfm-qt-0.13.1/share/mime/packages/libfm-qt-mimetypes.xml
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j3k46ff4i767vxiajc1dy41fd5smdqid-libfm-qt-0.13.1
shrinking /nix/store/j3k46ff4i767vxiajc1dy41fd5smdqid-libfm-qt-0.13.1/lib/libfm-qt.so.5.0.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j3k46ff4i767vxiajc1dy41fd5smdqid-libfm-qt-0.13.1/lib
patching script interpreter paths in /nix/store/j3k46ff4i767vxiajc1dy41fd5smdqid-libfm-qt-0.13.1
checking for references to /build in /nix/store/j3k46ff4i767vxiajc1dy41fd5smdqid-libfm-qt-0.13.1...
postPatchMkspecs
```

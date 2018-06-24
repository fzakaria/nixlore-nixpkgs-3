From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.libfm-qt: 0.12.0 -> 0.13.1
Date: Sun, 24 Jun 2018 05:41:23 +0000
Message-ID: <42495.c399731206@nixpkgs.nixlore.dev>
In-Reply-To: <42495@nixpkgs.nixlore.dev>
References: <42495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42495#issuecomment-399731206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42495&attempt_id=cb935393-13e0-4ae4-9d89-2a8ee7498dd1)

Attempted: lxqt.libfm-qt

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pghf8m72ilqxchl540z1arizv8iskyjm-libfm-qt-0.13.1
shrinking /nix/store/pghf8m72ilqxchl540z1arizv8iskyjm-libfm-qt-0.13.1/lib/libfm-qt.so.5.0.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pghf8m72ilqxchl540z1arizv8iskyjm-libfm-qt-0.13.1/lib
patching script interpreter paths in /nix/store/pghf8m72ilqxchl540z1arizv8iskyjm-libfm-qt-0.13.1
checking for references to /build in /nix/store/pghf8m72ilqxchl540z1arizv8iskyjm-libfm-qt-0.13.1...
postPatchMkspecs
/nix/store/pghf8m72ilqxchl540z1arizv8iskyjm-libfm-qt-0.13.1
```

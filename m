From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfxr-qt: init at 1.2.0
Date: Tue, 30 Oct 2018 12:07:10 +0000
Message-ID: <49451.c434275213@nixpkgs.nixlore.dev>
In-Reply-To: <49451@nixpkgs.nixlore.dev>
References: <49451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49451#issuecomment-434275213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49451&attempt_id=189b1bee-f9d7-4cff-9b3b-e5ae16d80e6a)

Attempted: sfxr-qt

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c9cf6j224lxck6gxy2ghlcij882rjz98-sfxr-qt-1.2.0
shrinking /nix/store/c9cf6j224lxck6gxy2ghlcij882rjz98-sfxr-qt-1.2.0/bin/sfxr-qt
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c9cf6j224lxck6gxy2ghlcij882rjz98-sfxr-qt-1.2.0/bin
patching script interpreter paths in /nix/store/c9cf6j224lxck6gxy2ghlcij882rjz98-sfxr-qt-1.2.0
checking for references to /build in /nix/store/c9cf6j224lxck6gxy2ghlcij882rjz98-sfxr-qt-1.2.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/c9cf6j224lxck6gxy2ghlcij882rjz98-sfxr-qt-1.2.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qscintilla: revert bump to fix the build
Date: Wed, 02 May 2018 15:44:18 +0000
Message-ID: <39860.c386023997@nixpkgs.nixlore.dev>
In-Reply-To: <39860@nixpkgs.nixlore.dev>
References: <39860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39860#issuecomment-386023997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39860&attempt_id=771deb7a-ea28-4368-a0a2-1c11b762c7c0)

Attempted: libsForQt5.qscintilla

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/53d6x8465f976ci1l8hkgzspi12vzh2y-qscintilla-qt5-2.9.4
shrinking /nix/store/53d6x8465f976ci1l8hkgzspi12vzh2y-qscintilla-qt5-2.9.4/lib/libqscintilla2.so.12.0.2
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/53d6x8465f976ci1l8hkgzspi12vzh2y-qscintilla-qt5-2.9.4/lib
patching script interpreter paths in /nix/store/53d6x8465f976ci1l8hkgzspi12vzh2y-qscintilla-qt5-2.9.4
checking for references to /build in /nix/store/53d6x8465f976ci1l8hkgzspi12vzh2y-qscintilla-qt5-2.9.4...
postPatchMkspecs
fixQtBuiltinPaths: Fixing Qt builtin paths in `/nix/store/53d6x8465f976ci1l8hkgzspi12vzh2y-qscintilla-qt5-2.9.4/mkspecs/features/qscintilla2.prf'...
postPatchMkspecs
/nix/store/53d6x8465f976ci1l8hkgzspi12vzh2y-qscintilla-qt5-2.9.4
```

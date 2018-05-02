From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qscintilla: revert bump to fix the build
Date: Wed, 02 May 2018 15:44:42 +0000
Message-ID: <39860.c386024124@nixpkgs.nixlore.dev>
In-Reply-To: <39860@nixpkgs.nixlore.dev>
References: <39860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39860#issuecomment-386024124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39860&attempt_id=f735a950-679f-44f1-8fc1-39474672244d)

Attempted: libsForQt5.qscintilla

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3zx47qf3xgnyzgzd3md842n6dhbf16ys-qscintilla-qt5-2.9.4
shrinking /nix/store/3zx47qf3xgnyzgzd3md842n6dhbf16ys-qscintilla-qt5-2.9.4/lib/libqscintilla2.so.12.0.2
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3zx47qf3xgnyzgzd3md842n6dhbf16ys-qscintilla-qt5-2.9.4/lib
patching script interpreter paths in /nix/store/3zx47qf3xgnyzgzd3md842n6dhbf16ys-qscintilla-qt5-2.9.4
checking for references to /build in /nix/store/3zx47qf3xgnyzgzd3md842n6dhbf16ys-qscintilla-qt5-2.9.4...
postPatchMkspecs
fixQtBuiltinPaths: Fixing Qt builtin paths in `/nix/store/3zx47qf3xgnyzgzd3md842n6dhbf16ys-qscintilla-qt5-2.9.4/mkspecs/features/qscintilla2.prf'...
postPatchMkspecs
/nix/store/3zx47qf3xgnyzgzd3md842n6dhbf16ys-qscintilla-qt5-2.9.4
```

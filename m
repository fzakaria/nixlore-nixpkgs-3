From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qscintilla: 2.9.4 -> 2.10.3
Date: Sun, 18 Mar 2018 16:53:44 +0000
Message-ID: <37330.c374015546@nixpkgs.nixlore.dev>
In-Reply-To: <37330@nixpkgs.nixlore.dev>
References: <37330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37330#issuecomment-374015546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37330&attempt_id=ed40eb08-b097-4a84-b856-f6d0e9bccd13)

Attempted: libsForQt5.qscintilla

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vzsvg0rslqdbkqf5ilcskf57ah1sscli-qscintilla-qt5-2.10.3
shrinking /nix/store/vzsvg0rslqdbkqf5ilcskf57ah1sscli-qscintilla-qt5-2.10.3/lib/libqscintilla2_qt5.so.13.1.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vzsvg0rslqdbkqf5ilcskf57ah1sscli-qscintilla-qt5-2.10.3/lib
patching script interpreter paths in /nix/store/vzsvg0rslqdbkqf5ilcskf57ah1sscli-qscintilla-qt5-2.10.3
checking for references to /build in /nix/store/vzsvg0rslqdbkqf5ilcskf57ah1sscli-qscintilla-qt5-2.10.3...
postPatchMkspecs
fixQtBuiltinPaths: Fixing Qt builtin paths in `/nix/store/vzsvg0rslqdbkqf5ilcskf57ah1sscli-qscintilla-qt5-2.10.3/mkspecs/features/qscintilla2.prf'...
postPatchMkspecs
/nix/store/vzsvg0rslqdbkqf5ilcskf57ah1sscli-qscintilla-qt5-2.10.3
```

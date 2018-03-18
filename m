From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qscintilla: 2.9.4 -> 2.10.3
Date: Sun, 18 Mar 2018 16:51:38 +0000
Message-ID: <37330.c374015372@nixpkgs.nixlore.dev>
In-Reply-To: <37330@nixpkgs.nixlore.dev>
References: <37330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37330#issuecomment-374015372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37330&attempt_id=dfe0eb78-8750-4dc7-904e-d5f088783a29)

Attempted: libsForQt5.qscintilla

Partial log (click to expand)
```
unpacking sources
unpacking source archive /nix/store/aslzqk4pyf28914az5r4c8y0gfm8zsz7-QScintilla_gpl-2.10.3.zip
source root is QScintilla_gpl-2.10.3
setting SOURCE_DATE_EPOCH to timestamp 1519728662 of file QScintilla_gpl-2.10.3/example-Qt4Qt5/mainwindow.h
patching sources
configuring
Info: creating stash file /private/tmp/nix-build-qscintilla-qt5-2.10.3.drv-0/QScintilla_gpl-2.10.3/Qt4Qt5/.qmake.stash
Project ERROR: Unknown module(s) in QT: macextras
builder for '/nix/store/b7xg2fhhqcwhdlq9s729r3pb7i9gw5v7-qscintilla-qt5-2.10.3.drv' failed with exit code 3
error: build of '/nix/store/b7xg2fhhqcwhdlq9s729r3pb7i9gw5v7-qscintilla-qt5-2.10.3.drv' failed
```

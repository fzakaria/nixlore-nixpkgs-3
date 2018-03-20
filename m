From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 3.3.3 -> 4.0.0
Date: Tue, 20 Mar 2018 17:08:54 +0000
Message-ID: <37461.c374679158@nixpkgs.nixlore.dev>
In-Reply-To: <37461@nixpkgs.nixlore.dev>
References: <37461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37461#issuecomment-374679158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37461&attempt_id=ddf73e81-9907-4ec1-898c-ea8a7b55bfa8)

Attempted: krita

Partial log (click to expand)
```
shrinking /nix/store/s6r8bcfd0b9vy45g4jgwib62npg32973-krita-4.0.0/lib/qt-5.10/qml/org/krita/draganddrop/libdraganddropplugin.so
shrinking /nix/store/s6r8bcfd0b9vy45g4jgwib62npg32973-krita-4.0.0/lib/qt-5.10/qml/org/krita/sketch/libkritasketchplugin.so
shrinking /nix/store/s6r8bcfd0b9vy45g4jgwib62npg32973-krita-4.0.0/lib/libkritawidgets.so.16.0.0
shrinking /nix/store/s6r8bcfd0b9vy45g4jgwib62npg32973-krita-4.0.0/lib/libkritacommand.so.16.0.0
shrinking /nix/store/s6r8bcfd0b9vy45g4jgwib62npg32973-krita-4.0.0/lib/libkritawidgetutils.so.16.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s6r8bcfd0b9vy45g4jgwib62npg32973-krita-4.0.0/lib  /nix/store/s6r8bcfd0b9vy45g4jgwib62npg32973-krita-4.0.0/bin
patching script interpreter paths in /nix/store/s6r8bcfd0b9vy45g4jgwib62npg32973-krita-4.0.0
checking for references to /tmp/nix-build-krita-4.0.0.drv-0 in /nix/store/s6r8bcfd0b9vy45g4jgwib62npg32973-krita-4.0.0...
postPatchMkspecs
```

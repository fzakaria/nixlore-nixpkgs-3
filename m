From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discover: init at 5.15.3
Date: Mon, 21 May 2018 07:03:52 +0000
Message-ID: <34756.c390570970@nixpkgs.nixlore.dev>
In-Reply-To: <34756@nixpkgs.nixlore.dev>
References: <34756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34756#issuecomment-390570970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34756&attempt_id=ac32a7f0-cbfe-4458-8208-5b3febaa0b18)

Attempted: appstream-qt, discover

Partial log (click to expand)
```
shrinking /nix/store/n0wm3w38dsl7sd1bcs6zsjayczsra73s-discover-5.12.5/lib/qt-5.10/plugins/discover-notifier/FlatpakNotifier.so
shrinking /nix/store/n0wm3w38dsl7sd1bcs6zsjayczsra73s-discover-5.12.5/lib/qt-5.10/qml/org/kde/discovernotifier/libDiscoverNotifierDeclarativePlugin.so
shrinking /nix/store/n0wm3w38dsl7sd1bcs6zsjayczsra73s-discover-5.12.5/lib/libexec/kf5/discover/runservice
shrinking /nix/store/n0wm3w38dsl7sd1bcs6zsjayczsra73s-discover-5.12.5/bin/plasma-discover
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n0wm3w38dsl7sd1bcs6zsjayczsra73s-discover-5.12.5/lib  /nix/store/n0wm3w38dsl7sd1bcs6zsjayczsra73s-discover-5.12.5/bin
patching script interpreter paths in /nix/store/n0wm3w38dsl7sd1bcs6zsjayczsra73s-discover-5.12.5
checking for references to /build in /nix/store/n0wm3w38dsl7sd1bcs6zsjayczsra73s-discover-5.12.5...
postPatchMkspecs
postPatchMkspecs
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] deepin: add update script and update some packages
Date: Wed, 31 Oct 2018 04:41:48 +0000
Message-ID: <49499.c434559023@nixpkgs.nixlore.dev>
In-Reply-To: <49499@nixpkgs.nixlore.dev>
References: <49499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49499#issuecomment-434559023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49499&attempt_id=a132ae31-38ea-4382-a6f9-82ef4d8cbc21)

Attempted: deepin.dde-api, deepin.dde-daemon, deepin.dde-qt-dbus-factory, deepin.dde-session-ui, deepin.deepin-desktop-base, deepin.deepin-desktop-schemas, deepin.deepin-image-viewer, deepin.deepin-movie-reborn, deepin.deepin-terminal, deepin.dtkcore, deepin.dtkwidget, deepin.go-gir-generator, deepin.go-lib, deepin.qt5dxcb-plugin, deepin.qt5integration

Partial log (click to expand)
```
shrinking /nix/store/q0yjszkabnslbkjhrjxl1ylxr8l5n6ca-dde-daemon-3.3.0/lib/deepin-daemon/dde-lockservice
shrinking /nix/store/q0yjszkabnslbkjhrjxl1ylxr8l5n6ca-dde-daemon-3.3.0/lib/deepin-daemon/dde-greeter-setter
shrinking /nix/store/q0yjszkabnslbkjhrjxl1ylxr8l5n6ca-dde-daemon-3.3.0/lib/deepin-daemon/dde-authority-pam
shrinking /nix/store/q0yjszkabnslbkjhrjxl1ylxr8l5n6ca-dde-daemon-3.3.0/lib/deepin-daemon/dde-authority
shrinking /nix/store/q0yjszkabnslbkjhrjxl1ylxr8l5n6ca-dde-daemon-3.3.0/lib/deepin-daemon/backlight_helper
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q0yjszkabnslbkjhrjxl1ylxr8l5n6ca-dde-daemon-3.3.0/lib
patching script interpreter paths in /nix/store/q0yjszkabnslbkjhrjxl1ylxr8l5n6ca-dde-daemon-3.3.0
checking for references to /build in /nix/store/q0yjszkabnslbkjhrjxl1ylxr8l5n6ca-dde-daemon-3.3.0...
error: build of '/nix/store/4lr35j9swgqd0dv7mayhpqy5vjpmbs0w-deepin-image-viewer-1.3.0.drv' failed
```

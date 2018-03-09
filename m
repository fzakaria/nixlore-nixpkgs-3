From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-qt: init at 0.1.20170824
Date: Fri, 09 Mar 2018 22:28:01 +0000
Message-ID: <36320.c371963449@nixpkgs.nixlore.dev>
In-Reply-To: <36320@nixpkgs.nixlore.dev>
References: <36320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36320#issuecomment-371963449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36320&attempt_id=58a7375c-bf15-46fd-862b-5d2b9d1cab3d)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nvk0b7m0k1bp1x395yb731c879k7isjb-gsettings-qt-0.1.20170824
shrinking /nix/store/nvk0b7m0k1bp1x395yb731c879k7isjb-gsettings-qt-0.1.20170824/lib/qt-5.10/qml/GSettings.1.0/libGSettingsQmlPlugin.so
shrinking /nix/store/nvk0b7m0k1bp1x395yb731c879k7isjb-gsettings-qt-0.1.20170824/lib/libgsettings-qt.so.1.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nvk0b7m0k1bp1x395yb731c879k7isjb-gsettings-qt-0.1.20170824/lib
patching script interpreter paths in /nix/store/nvk0b7m0k1bp1x395yb731c879k7isjb-gsettings-qt-0.1.20170824
checking for references to /build in /nix/store/nvk0b7m0k1bp1x395yb731c879k7isjb-gsettings-qt-0.1.20170824...
postPatchMkspecs
postPatchMkspecs
/nix/store/nvk0b7m0k1bp1x395yb731c879k7isjb-gsettings-qt-0.1.20170824
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-qt: init at 0.1.20170824
Date: Wed, 07 Mar 2018 12:56:21 +0000
Message-ID: <36320.c371129867@nixpkgs.nixlore.dev>
In-Reply-To: <36320@nixpkgs.nixlore.dev>
References: <36320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36320#issuecomment-371129867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36320&attempt_id=3d953672-de53-466d-84d2-7b7ab3b4cb2a)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5gksrgm8vs6rl7wrcjbwcrpn5r1p7ci8-gsettings-qt-0.1.20170824
shrinking /nix/store/5gksrgm8vs6rl7wrcjbwcrpn5r1p7ci8-gsettings-qt-0.1.20170824/lib/qt-5.10/qml/GSettings.1.0/libGSettingsQmlPlugin.so
shrinking /nix/store/5gksrgm8vs6rl7wrcjbwcrpn5r1p7ci8-gsettings-qt-0.1.20170824/lib/libgsettings-qt.so.1.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5gksrgm8vs6rl7wrcjbwcrpn5r1p7ci8-gsettings-qt-0.1.20170824/lib
patching script interpreter paths in /nix/store/5gksrgm8vs6rl7wrcjbwcrpn5r1p7ci8-gsettings-qt-0.1.20170824
checking for references to /build in /nix/store/5gksrgm8vs6rl7wrcjbwcrpn5r1p7ci8-gsettings-qt-0.1.20170824...
postPatchMkspecs
/nix/store/5gksrgm8vs6rl7wrcjbwcrpn5r1p7ci8-gsettings-qt-0.1.20170824
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-qt: init at 0.1.20170824
Date: Fri, 09 Mar 2018 04:01:37 +0000
Message-ID: <36320.c371707009@nixpkgs.nixlore.dev>
In-Reply-To: <36320@nixpkgs.nixlore.dev>
References: <36320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36320#issuecomment-371707009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36320&attempt_id=9bd110d7-71e5-4526-98ed-18ce33aa3cd6)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gxd003ff5szxg8plhnlf52sjgcmsswr0-gsettings-qt-0.1.20170824
shrinking /nix/store/gxd003ff5szxg8plhnlf52sjgcmsswr0-gsettings-qt-0.1.20170824/lib/libgsettings-qt.so.1.0.0
shrinking /nix/store/gxd003ff5szxg8plhnlf52sjgcmsswr0-gsettings-qt-0.1.20170824/lib/qt-5.10/qml/GSettings.1.0/libGSettingsQmlPlugin.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gxd003ff5szxg8plhnlf52sjgcmsswr0-gsettings-qt-0.1.20170824/lib
patching script interpreter paths in /nix/store/gxd003ff5szxg8plhnlf52sjgcmsswr0-gsettings-qt-0.1.20170824
checking for references to /build in /nix/store/gxd003ff5szxg8plhnlf52sjgcmsswr0-gsettings-qt-0.1.20170824...
postPatchMkspecs
postPatchMkspecs
/nix/store/gxd003ff5szxg8plhnlf52sjgcmsswr0-gsettings-qt-0.1.20170824
```

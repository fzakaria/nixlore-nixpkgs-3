From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-qt: init at 0.1.20170824
Date: Sat, 10 Mar 2018 10:39:04 +0000
Message-ID: <36320.c372020249@nixpkgs.nixlore.dev>
In-Reply-To: <36320@nixpkgs.nixlore.dev>
References: <36320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36320#issuecomment-372020249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36320&attempt_id=19908d78-b931-4cb5-ac85-a6038c2b9096)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/m73hbysd4gc8gccvzdci35imla2vmpq9-gsettings-qt-0.1.20170824
shrinking /nix/store/m73hbysd4gc8gccvzdci35imla2vmpq9-gsettings-qt-0.1.20170824/lib/qt-5.10/qml/GSettings.1.0/libGSettingsQmlPlugin.so
shrinking /nix/store/m73hbysd4gc8gccvzdci35imla2vmpq9-gsettings-qt-0.1.20170824/lib/libgsettings-qt.so.1.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m73hbysd4gc8gccvzdci35imla2vmpq9-gsettings-qt-0.1.20170824/lib
patching script interpreter paths in /nix/store/m73hbysd4gc8gccvzdci35imla2vmpq9-gsettings-qt-0.1.20170824
checking for references to /build in /nix/store/m73hbysd4gc8gccvzdci35imla2vmpq9-gsettings-qt-0.1.20170824...
postPatchMkspecs
postPatchMkspecs
/nix/store/m73hbysd4gc8gccvzdci35imla2vmpq9-gsettings-qt-0.1.20170824
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebkit: Fixes modules src being subtly broken.
Date: Tue, 11 Sep 2018 02:44:02 +0000
Message-ID: <46383.c420127884@nixpkgs.nixlore.dev>
In-Reply-To: <46383@nixpkgs.nixlore.dev>
References: <46383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46383#issuecomment-420127884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46383&attempt_id=7b8d1856-8018-4886-924b-9592f5cfeea4)

Attempted: qt59.qtwebkit, qt56.qtwebkit, qt511.qtwebkit

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/vsp5i1zzhnawn0jrx1f0pqaji6nxggn1-qtwebkit-5.9.1-dev/lib
patching script interpreter paths in /nix/store/vsp5i1zzhnawn0jrx1f0pqaji6nxggn1-qtwebkit-5.9.1-dev
checking for references to /build in /nix/store/vsp5i1zzhnawn0jrx1f0pqaji6nxggn1-qtwebkit-5.9.1-dev...
postPatchMkspecs
fixQtModulePaths: Fixing module paths in `/nix/store/vsp5i1zzhnawn0jrx1f0pqaji6nxggn1-qtwebkit-5.9.1-dev/mkspecs/modules/qt_lib_webkitwidgets.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/vsp5i1zzhnawn0jrx1f0pqaji6nxggn1-qtwebkit-5.9.1-dev/mkspecs/modules/qt_lib_webkitwidgets_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/vsp5i1zzhnawn0jrx1f0pqaji6nxggn1-qtwebkit-5.9.1-dev/mkspecs/modules/qt_lib_webkit.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/vsp5i1zzhnawn0jrx1f0pqaji6nxggn1-qtwebkit-5.9.1-dev/mkspecs/modules/qt_lib_webkit_private.pri'...
postPatchMkspecs
error: build of '/nix/store/m3irm3x8lafnhalfz2hybj0pm1j34vkh-qtwebkit-5.212-alpha-01-26-2018.drv' failed
```

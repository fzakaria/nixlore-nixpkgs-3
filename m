From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-image-viewer: init at 1.2.23
Date: Tue, 11 Sep 2018 13:11:50 +0000
Message-ID: <46463.c420269128@nixpkgs.nixlore.dev>
In-Reply-To: <46463@nixpkgs.nixlore.dev>
References: <46463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46463#issuecomment-420269128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46463&attempt_id=a86f6b8b-491d-4fd2-a254-f0991c3a4fa4)

Attempted: deepin.deepin-image-viewer

Partial log (click to expand)
```
shrinking /nix/store/8yl1jmc3hz2sq246ibmc5fskl27m6bn6-deepin-image-viewer-1.2.23/bin/deepin-image-viewer
shrinking /nix/store/8yl1jmc3hz2sq246ibmc5fskl27m6bn6-deepin-image-viewer-1.2.23/lib/qt-5.11/plugins/imageformats/libxraw.so
shrinking /nix/store/8yl1jmc3hz2sq246ibmc5fskl27m6bn6-deepin-image-viewer-1.2.23/lib/qt-5.11/plugins/imageformats/libxfreeimage.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8yl1jmc3hz2sq246ibmc5fskl27m6bn6-deepin-image-viewer-1.2.23/lib  /nix/store/8yl1jmc3hz2sq246ibmc5fskl27m6bn6-deepin-image-viewer-1.2.23/bin
patching script interpreter paths in /nix/store/8yl1jmc3hz2sq246ibmc5fskl27m6bn6-deepin-image-viewer-1.2.23
checking for references to /build in /nix/store/8yl1jmc3hz2sq246ibmc5fskl27m6bn6-deepin-image-viewer-1.2.23...
postPatchMkspecs
postPatchMkspecs
/nix/store/8yl1jmc3hz2sq246ibmc5fskl27m6bn6-deepin-image-viewer-1.2.23
```

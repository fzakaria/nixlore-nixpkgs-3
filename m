From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-image-viewer: init at 1.2.23
Date: Mon, 10 Sep 2018 04:52:39 +0000
Message-ID: <46463.c419786736@nixpkgs.nixlore.dev>
In-Reply-To: <46463@nixpkgs.nixlore.dev>
References: <46463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46463#issuecomment-419786736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46463&attempt_id=340895cf-954d-48d9-89dc-1526df4ed59c)

Attempted: deepin.deepin-image-viewer

Partial log (click to expand)
```
shrinking /nix/store/xw3wxc7pshkcjpxydcss41av8whhkahw-deepin-image-viewer-1.2.23/bin/deepin-image-viewer
shrinking /nix/store/xw3wxc7pshkcjpxydcss41av8whhkahw-deepin-image-viewer-1.2.23/lib/qt-5.11/plugins/imageformats/libxraw.so
shrinking /nix/store/xw3wxc7pshkcjpxydcss41av8whhkahw-deepin-image-viewer-1.2.23/lib/qt-5.11/plugins/imageformats/libxfreeimage.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xw3wxc7pshkcjpxydcss41av8whhkahw-deepin-image-viewer-1.2.23/lib  /nix/store/xw3wxc7pshkcjpxydcss41av8whhkahw-deepin-image-viewer-1.2.23/bin
patching script interpreter paths in /nix/store/xw3wxc7pshkcjpxydcss41av8whhkahw-deepin-image-viewer-1.2.23
checking for references to /build in /nix/store/xw3wxc7pshkcjpxydcss41av8whhkahw-deepin-image-viewer-1.2.23...
postPatchMkspecs
postPatchMkspecs
/nix/store/xw3wxc7pshkcjpxydcss41av8whhkahw-deepin-image-viewer-1.2.23
```

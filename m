From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-image-viewer: 1.2.23 -> 1.3.0
Date: Sat, 10 Nov 2018 10:30:52 +0000
Message-ID: <50154.c437574148@nixpkgs.nixlore.dev>
In-Reply-To: <50154@nixpkgs.nixlore.dev>
References: <50154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50154#issuecomment-437574148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50154&attempt_id=459cab5c-91f6-4179-bcdf-6e91cbe0634c)

Attempted: deepin.deepin-image-viewer

Partial log (click to expand)
```
shrinking /nix/store/cbg8wxqvvdc9xfw4khxlahyhp2nnm2pc-deepin-image-viewer-1.3.0/lib/qt-5.11/plugins/imageformats/libxfreeimage.so
shrinking /nix/store/cbg8wxqvvdc9xfw4khxlahyhp2nnm2pc-deepin-image-viewer-1.3.0/lib/qt-5.11/plugins/imageformats/libxraw.so
shrinking /nix/store/cbg8wxqvvdc9xfw4khxlahyhp2nnm2pc-deepin-image-viewer-1.3.0/bin/deepin-image-viewer
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cbg8wxqvvdc9xfw4khxlahyhp2nnm2pc-deepin-image-viewer-1.3.0/lib  /nix/store/cbg8wxqvvdc9xfw4khxlahyhp2nnm2pc-deepin-image-viewer-1.3.0/bin
patching script interpreter paths in /nix/store/cbg8wxqvvdc9xfw4khxlahyhp2nnm2pc-deepin-image-viewer-1.3.0
checking for references to /build in /nix/store/cbg8wxqvvdc9xfw4khxlahyhp2nnm2pc-deepin-image-viewer-1.3.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/cbg8wxqvvdc9xfw4khxlahyhp2nnm2pc-deepin-image-viewer-1.3.0
```

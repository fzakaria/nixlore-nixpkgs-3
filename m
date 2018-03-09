From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kipi-plugins: 5.2.0 -> 5.8.0
Date: Fri, 09 Mar 2018 05:14:00 +0000
Message-ID: <36603.c371715691@nixpkgs.nixlore.dev>
In-Reply-To: <36603@nixpkgs.nixlore.dev>
References: <36603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36603#issuecomment-371715691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36603&attempt_id=4ee98c48-c911-41bb-94b2-267ae7db2e19)

Partial log (click to expand)
```
shrinking /nix/store/r9zvj1bx8gh4v7wqcd45vw0gams3al7c-kipi-plugins-5.8.0/lib/qt-5.10/plugins/kipiplugin_facebook.so
shrinking /nix/store/r9zvj1bx8gh4v7wqcd45vw0gams3al7c-kipi-plugins-5.8.0/lib/qt-5.10/plugins/kipiplugin_dropbox.so
shrinking /nix/store/r9zvj1bx8gh4v7wqcd45vw0gams3al7c-kipi-plugins-5.8.0/lib/qt-5.10/plugins/kipiplugin_flickr.so
shrinking /nix/store/r9zvj1bx8gh4v7wqcd45vw0gams3al7c-kipi-plugins-5.8.0/lib/libKF5kipiplugins.so.5.8.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r9zvj1bx8gh4v7wqcd45vw0gams3al7c-kipi-plugins-5.8.0/lib
patching script interpreter paths in /nix/store/r9zvj1bx8gh4v7wqcd45vw0gams3al7c-kipi-plugins-5.8.0
checking for references to /build in /nix/store/r9zvj1bx8gh4v7wqcd45vw0gams3al7c-kipi-plugins-5.8.0...
postPatchMkspecs
/nix/store/r9zvj1bx8gh4v7wqcd45vw0gams3al7c-kipi-plugins-5.8.0
```

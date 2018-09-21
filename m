From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: 0.2.1 -> 0.2.80
Date: Fri, 21 Sep 2018 00:51:11 +0000
Message-ID: <47085.c423379251@nixpkgs.nixlore.dev>
In-Reply-To: <47085@nixpkgs.nixlore.dev>
References: <47085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47085#issuecomment-423379251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47085&attempt_id=d488394a-3308-4c20-b943-9268f0e1ba9b)

Attempted: elisa

Partial log (click to expand)
```
shrinking /nix/store/ymc9mjjsx0i8bl3jaxj3r9ymahhdqhf0-elisa-0.2.80/lib/qt-5.11/plugins/kcms/kcm_elisa_local_file.so
shrinking /nix/store/ymc9mjjsx0i8bl3jaxj3r9ymahhdqhf0-elisa-0.2.80/lib/qt-5.11/qml/org/kde/elisa/libelisaqmlplugin.so
shrinking /nix/store/ymc9mjjsx0i8bl3jaxj3r9ymahhdqhf0-elisa-0.2.80/lib/libelisaLib.so.0.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ymc9mjjsx0i8bl3jaxj3r9ymahhdqhf0-elisa-0.2.80/lib  /nix/store/ymc9mjjsx0i8bl3jaxj3r9ymahhdqhf0-elisa-0.2.80/bin
patching script interpreter paths in /nix/store/ymc9mjjsx0i8bl3jaxj3r9ymahhdqhf0-elisa-0.2.80
checking for references to /build in /nix/store/ymc9mjjsx0i8bl3jaxj3r9ymahhdqhf0-elisa-0.2.80...
postPatchMkspecs
postPatchMkspecs
/nix/store/ymc9mjjsx0i8bl3jaxj3r9ymahhdqhf0-elisa-0.2.80
```

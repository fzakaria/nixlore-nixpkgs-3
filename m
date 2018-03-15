From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5ct: 0.34 -> 0.35
Date: Thu, 15 Mar 2018 10:32:44 +0000
Message-ID: <37088.c373331199@nixpkgs.nixlore.dev>
In-Reply-To: <37088@nixpkgs.nixlore.dev>
References: <37088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37088#issuecomment-373331199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37088&attempt_id=d9e14da9-456d-433f-ad1b-74b84b8a5b6f)

Attempted: qt5ct

Partial log (click to expand)
```
shrinking /nix/store/09w800gzw7r649858m96yq9vi4c7ap46-qt5ct-0.35/bin/qt5ct
shrinking /nix/store/09w800gzw7r649858m96yq9vi4c7ap46-qt5ct-0.35/lib/qt-5.10/plugins/styles/libqt5ct-style.so
shrinking /nix/store/09w800gzw7r649858m96yq9vi4c7ap46-qt5ct-0.35/lib/qt-5.10/plugins/platformthemes/libqt5ct.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/09w800gzw7r649858m96yq9vi4c7ap46-qt5ct-0.35/lib  /nix/store/09w800gzw7r649858m96yq9vi4c7ap46-qt5ct-0.35/bin
patching script interpreter paths in /nix/store/09w800gzw7r649858m96yq9vi4c7ap46-qt5ct-0.35
checking for references to /build in /nix/store/09w800gzw7r649858m96yq9vi4c7ap46-qt5ct-0.35...
postPatchMkspecs
postPatchMkspecs
/nix/store/09w800gzw7r649858m96yq9vi4c7ap46-qt5ct-0.35
```

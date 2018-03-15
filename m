From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5ct: 0.34 -> 0.35
Date: Thu, 15 Mar 2018 10:31:23 +0000
Message-ID: <37088.c373330824@nixpkgs.nixlore.dev>
In-Reply-To: <37088@nixpkgs.nixlore.dev>
References: <37088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37088#issuecomment-373330824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37088&attempt_id=fea268dc-1afa-48a2-898c-3f8dcad1d0b3)

Attempted: qt5ct

Partial log (click to expand)
```
shrinking /nix/store/h9fjwqzf4pp9xmqz5sqzj2kjbygmcy6i-qt5ct-0.35/bin/qt5ct
shrinking /nix/store/h9fjwqzf4pp9xmqz5sqzj2kjbygmcy6i-qt5ct-0.35/lib/qt-5.10/plugins/styles/libqt5ct-style.so
shrinking /nix/store/h9fjwqzf4pp9xmqz5sqzj2kjbygmcy6i-qt5ct-0.35/lib/qt-5.10/plugins/platformthemes/libqt5ct.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h9fjwqzf4pp9xmqz5sqzj2kjbygmcy6i-qt5ct-0.35/lib  /nix/store/h9fjwqzf4pp9xmqz5sqzj2kjbygmcy6i-qt5ct-0.35/bin
patching script interpreter paths in /nix/store/h9fjwqzf4pp9xmqz5sqzj2kjbygmcy6i-qt5ct-0.35
checking for references to /build in /nix/store/h9fjwqzf4pp9xmqz5sqzj2kjbygmcy6i-qt5ct-0.35...
postPatchMkspecs
postPatchMkspecs
/nix/store/h9fjwqzf4pp9xmqz5sqzj2kjbygmcy6i-qt5ct-0.35
```

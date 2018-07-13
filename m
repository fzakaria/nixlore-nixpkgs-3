From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: 0.2.0 -> 0.2.1
Date: Fri, 13 Jul 2018 12:15:39 +0000
Message-ID: <43478.c404815998@nixpkgs.nixlore.dev>
In-Reply-To: <43478@nixpkgs.nixlore.dev>
References: <43478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43478#issuecomment-404815998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43478&attempt_id=1f4115aa-60de-45bf-bb03-73ea077fcb87)

Attempted: elisa

Partial log (click to expand)
```
shrinking /nix/store/jasc2g9p6m0qpn6m3k3k5wbx0lzr043j-elisa-0.2.1/lib/qt-5.11/plugins/kcms/kcm_elisa_local_file.so
shrinking /nix/store/jasc2g9p6m0qpn6m3k3k5wbx0lzr043j-elisa-0.2.1/lib/qt-5.11/qml/org/kde/elisa/libelisaqmlplugin.so
shrinking /nix/store/jasc2g9p6m0qpn6m3k3k5wbx0lzr043j-elisa-0.2.1/bin/.elisa-wrapped
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jasc2g9p6m0qpn6m3k3k5wbx0lzr043j-elisa-0.2.1/lib  /nix/store/jasc2g9p6m0qpn6m3k3k5wbx0lzr043j-elisa-0.2.1/bin
patching script interpreter paths in /nix/store/jasc2g9p6m0qpn6m3k3k5wbx0lzr043j-elisa-0.2.1
checking for references to /build in /nix/store/jasc2g9p6m0qpn6m3k3k5wbx0lzr043j-elisa-0.2.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/jasc2g9p6m0qpn6m3k3k5wbx0lzr043j-elisa-0.2.1
```

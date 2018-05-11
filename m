From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falkon: 3.0.0 -> 3.0.1
Date: Fri, 11 May 2018 15:23:07 +0000
Message-ID: <40359.c388396696@nixpkgs.nixlore.dev>
In-Reply-To: <40359@nixpkgs.nixlore.dev>
References: <40359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40359#issuecomment-388396696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40359&attempt_id=44aaad00-c83b-41a5-88c9-e6e543f2551c)

Attempted: falkon

Partial log (click to expand)
```
shrinking /nix/store/daa848kdkmv0l77b796h86djs0yn2wwh-falkon-3.0.1/lib/qt-5.10/plugins/falkon/TabManager.so
shrinking /nix/store/daa848kdkmv0l77b796h86djs0yn2wwh-falkon-3.0.1/lib/qt-5.10/plugins/falkon/VerticalTabs.so
shrinking /nix/store/daa848kdkmv0l77b796h86djs0yn2wwh-falkon-3.0.1/lib/qt-5.10/plugins/falkon/KWalletPasswords.so
shrinking /nix/store/daa848kdkmv0l77b796h86djs0yn2wwh-falkon-3.0.1/bin/falkon
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/daa848kdkmv0l77b796h86djs0yn2wwh-falkon-3.0.1/lib  /nix/store/daa848kdkmv0l77b796h86djs0yn2wwh-falkon-3.0.1/bin
patching script interpreter paths in /nix/store/daa848kdkmv0l77b796h86djs0yn2wwh-falkon-3.0.1
checking for references to /build in /nix/store/daa848kdkmv0l77b796h86djs0yn2wwh-falkon-3.0.1...
postPatchMkspecs
postPatchMkspecs
```

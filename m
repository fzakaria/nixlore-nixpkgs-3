From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.libqtxdg: 3.1.0 -> 3.2.0
Date: Thu, 24 May 2018 22:18:57 +0000
Message-ID: <41059.c391883596@nixpkgs.nixlore.dev>
In-Reply-To: <41059@nixpkgs.nixlore.dev>
References: <41059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41059#issuecomment-391883596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41059&attempt_id=b44739cb-d621-4918-9b78-a0ad77fd3e73)

Attempted: lxqt.libqtxdg

Partial log (click to expand)
```
shrinking /nix/store/957sp40djp45jh9nawqm07g19hna2i6k-libqtxdg-3.2.0/lib/libQt5Xdg.so.3.2.0
shrinking /nix/store/957sp40djp45jh9nawqm07g19hna2i6k-libqtxdg-3.2.0/lib/libQt5XdgIconLoader.so.3.2.0
shrinking /nix/store/957sp40djp45jh9nawqm07g19hna2i6k-libqtxdg-3.2.0/lib/qt-5.10/plugins/libQt5XdgIconPlugin.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/957sp40djp45jh9nawqm07g19hna2i6k-libqtxdg-3.2.0/lib
patching script interpreter paths in /nix/store/957sp40djp45jh9nawqm07g19hna2i6k-libqtxdg-3.2.0
checking for references to /build in /nix/store/957sp40djp45jh9nawqm07g19hna2i6k-libqtxdg-3.2.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/957sp40djp45jh9nawqm07g19hna2i6k-libqtxdg-3.2.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.libqtxdg: 3.1.0 -> 3.2.0
Date: Thu, 24 May 2018 22:20:03 +0000
Message-ID: <41059.c391883803@nixpkgs.nixlore.dev>
In-Reply-To: <41059@nixpkgs.nixlore.dev>
References: <41059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41059#issuecomment-391883803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41059&attempt_id=d5ea4568-a647-4799-9470-2cfaf093b9c6)

Attempted: lxqt.libqtxdg

Partial log (click to expand)
```
shrinking /nix/store/n0arpjdis908w6g375wblar9q9c8s4i7-libqtxdg-3.2.0/lib/libQt5Xdg.so.3.2.0
shrinking /nix/store/n0arpjdis908w6g375wblar9q9c8s4i7-libqtxdg-3.2.0/lib/qt-5.10/plugins/libQt5XdgIconPlugin.so
shrinking /nix/store/n0arpjdis908w6g375wblar9q9c8s4i7-libqtxdg-3.2.0/lib/libQt5XdgIconLoader.so.3.2.0
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n0arpjdis908w6g375wblar9q9c8s4i7-libqtxdg-3.2.0/lib
patching script interpreter paths in /nix/store/n0arpjdis908w6g375wblar9q9c8s4i7-libqtxdg-3.2.0
checking for references to /build in /nix/store/n0arpjdis908w6g375wblar9q9c8s4i7-libqtxdg-3.2.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/n0arpjdis908w6g375wblar9q9c8s4i7-libqtxdg-3.2.0
```

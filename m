From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: include headers in wireshark.dev, to support building wireshark plugins
Date: Sat, 27 Oct 2018 13:11:35 +0000
Message-ID: <49242.c433619041@nixpkgs.nixlore.dev>
In-Reply-To: <49242@nixpkgs.nixlore.dev>
References: <49242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49242#issuecomment-433619041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49242&attempt_id=a5a70fd0-b71c-474e-a05a-3407d2f72389)

Attempted: wireshark

Partial log (click to expand)
```
/nix/store/2fcp0qavk5dhvdsf5vaqwzfhw39f5rbs-wireshark-qt-2.6.4/Applications/Wireshark.app/Contents/Frameworks/libwscodecs.2.0.0.dylib: fixing dylib
/nix/store/2fcp0qavk5dhvdsf5vaqwzfhw39f5rbs-wireshark-qt-2.6.4/Applications/Wireshark.app/Contents/Frameworks/libwsutil.9.0.0.dylib: fixing dylib
/nix/store/2fcp0qavk5dhvdsf5vaqwzfhw39f5rbs-wireshark-qt-2.6.4/lib/libwireshark.11.1.4.dylib: fixing dylib
/nix/store/2fcp0qavk5dhvdsf5vaqwzfhw39f5rbs-wireshark-qt-2.6.4/lib/libwiretap.8.0.4.dylib: fixing dylib
/nix/store/2fcp0qavk5dhvdsf5vaqwzfhw39f5rbs-wireshark-qt-2.6.4/lib/libwscodecs.2.0.0.dylib: fixing dylib
/nix/store/2fcp0qavk5dhvdsf5vaqwzfhw39f5rbs-wireshark-qt-2.6.4/lib/libwsutil.9.0.0.dylib: fixing dylib
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5dkpaal34svddsdmrrbnnhklsibl1vjz-wireshark-qt-2.6.4-dev/lib
patching script interpreter paths in /nix/store/5dkpaal34svddsdmrrbnnhklsibl1vjz-wireshark-qt-2.6.4-dev
postPatchMkspecs
```

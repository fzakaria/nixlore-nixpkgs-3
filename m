From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo-gui: 18.08 -> 18.08.1
Date: Thu, 20 Sep 2018 17:14:55 +0000
Message-ID: <47013.c423262764@nixpkgs.nixlore.dev>
In-Reply-To: <47013@nixpkgs.nixlore.dev>
References: <47013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47013#issuecomment-423262764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47013&attempt_id=fe71f2be-35d0-41a1-adc8-a6051470bd79)

Attempted: mediainfo-gui

Partial log (click to expand)
```
make[2]: Leaving directory '/build/MediaInfo/Project/GNU/GUI'
make[1]: Leaving directory '/build/MediaInfo/Project/GNU/GUI'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hqgnal08lv431rvnxy2m12v8cwz20xlm-mediainfo-gui-18.08.1
shrinking /nix/store/hqgnal08lv431rvnxy2m12v8cwz20xlm-mediainfo-gui-18.08.1/bin/mediainfo-gui
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hqgnal08lv431rvnxy2m12v8cwz20xlm-mediainfo-gui-18.08.1/bin
patching script interpreter paths in /nix/store/hqgnal08lv431rvnxy2m12v8cwz20xlm-mediainfo-gui-18.08.1
checking for references to /build in /nix/store/hqgnal08lv431rvnxy2m12v8cwz20xlm-mediainfo-gui-18.08.1...
/nix/store/hqgnal08lv431rvnxy2m12v8cwz20xlm-mediainfo-gui-18.08.1
```

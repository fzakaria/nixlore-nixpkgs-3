From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: opal: build with gcc6
Date: Tue, 27 Mar 2018 22:10:13 +0000
Message-ID: <37942.c376692496@nixpkgs.nixlore.dev>
In-Reply-To: <37942@nixpkgs.nixlore.dev>
References: <37942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37942#issuecomment-376692496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37942&attempt_id=f9c463ac-069b-4dbd-9280-47014415e935)

Attempted: opal

Partial log (click to expand)
```
shrinking /nix/store/rwyw82aw6354v376y6chcx5ghwyprbyl-opal-3.10.10/lib/opal-3.10.10/codecs/video/h264_x264_ptplugin.so
shrinking /nix/store/rwyw82aw6354v376y6chcx5ghwyprbyl-opal-3.10.10/lib/opal-3.10.10/codecs/video/h263_ffmpeg_ptplugin.so
shrinking /nix/store/rwyw82aw6354v376y6chcx5ghwyprbyl-opal-3.10.10/lib/opal-3.10.10/codecs/video/h261_vic_ptplugin.so
shrinking /nix/store/rwyw82aw6354v376y6chcx5ghwyprbyl-opal-3.10.10/lib/opal-3.10.10/codecs/video/theora_ptplugin.so
shrinking /nix/store/rwyw82aw6354v376y6chcx5ghwyprbyl-opal-3.10.10/lib/libopal.so.3.10.10
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rwyw82aw6354v376y6chcx5ghwyprbyl-opal-3.10.10/lib
patching script interpreter paths in /nix/store/rwyw82aw6354v376y6chcx5ghwyprbyl-opal-3.10.10
checking for references to /build in /nix/store/rwyw82aw6354v376y6chcx5ghwyprbyl-opal-3.10.10...
/nix/store/rwyw82aw6354v376y6chcx5ghwyprbyl-opal-3.10.10
```

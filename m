From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: 3.4.3 -> 3.4.4
Date: Sun, 25 Nov 2018 11:32:50 +0000
Message-ID: <51021.c441433791@nixpkgs.nixlore.dev>
In-Reply-To: <51021@nixpkgs.nixlore.dev>
References: <51021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51021#issuecomment-441433791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51021&attempt_id=0705ca71-91fb-42f7-b764-2140b8cd87a5)

Attempted: opencv3

Partial log (click to expand)
```
shrinking /nix/store/a948adgbha0x837vjbmgk8kh5yrrvx3m-opencv-3.4.4/bin/opencv_createsamples
shrinking /nix/store/a948adgbha0x837vjbmgk8kh5yrrvx3m-opencv-3.4.4/bin/opencv_waldboost_detector
shrinking /nix/store/a948adgbha0x837vjbmgk8kh5yrrvx3m-opencv-3.4.4/bin/opencv_annotation
shrinking /nix/store/a948adgbha0x837vjbmgk8kh5yrrvx3m-opencv-3.4.4/bin/opencv_traincascade
shrinking /nix/store/a948adgbha0x837vjbmgk8kh5yrrvx3m-opencv-3.4.4/bin/opencv_interactive-calibration
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a948adgbha0x837vjbmgk8kh5yrrvx3m-opencv-3.4.4/lib  /nix/store/a948adgbha0x837vjbmgk8kh5yrrvx3m-opencv-3.4.4/bin
patching script interpreter paths in /nix/store/a948adgbha0x837vjbmgk8kh5yrrvx3m-opencv-3.4.4
/nix/store/a948adgbha0x837vjbmgk8kh5yrrvx3m-opencv-3.4.4/bin/setup_vars_opencv3.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/a948adgbha0x837vjbmgk8kh5yrrvx3m-opencv-3.4.4...
```

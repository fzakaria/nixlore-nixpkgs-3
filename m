From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Mon, 26 Nov 2018 19:21:41 +0000
Message-ID: <51027.c441763516@nixpkgs.nixlore.dev>
In-Reply-To: <51027@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#issuecomment-441763516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51027&attempt_id=9fbff732-3264-4ba8-bce7-3c5ff9c65a6e)

Attempted: opencv4

Partial log (click to expand)
```
shrinking /nix/store/4l0gwflsw080gzmpn1wz0zrji036z7v9-opencv-4.0.0/bin/opencv_version
shrinking /nix/store/4l0gwflsw080gzmpn1wz0zrji036z7v9-opencv-4.0.0/bin/opencv_visualisation
shrinking /nix/store/4l0gwflsw080gzmpn1wz0zrji036z7v9-opencv-4.0.0/bin/opencv_waldboost_detector
shrinking /nix/store/4l0gwflsw080gzmpn1wz0zrji036z7v9-opencv-4.0.0/bin/opencv_annotation
shrinking /nix/store/4l0gwflsw080gzmpn1wz0zrji036z7v9-opencv-4.0.0/bin/opencv_interactive-calibration
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4l0gwflsw080gzmpn1wz0zrji036z7v9-opencv-4.0.0/lib  /nix/store/4l0gwflsw080gzmpn1wz0zrji036z7v9-opencv-4.0.0/bin
patching script interpreter paths in /nix/store/4l0gwflsw080gzmpn1wz0zrji036z7v9-opencv-4.0.0
/nix/store/4l0gwflsw080gzmpn1wz0zrji036z7v9-opencv-4.0.0/bin/setup_vars_opencv4.sh: interpreter directive changed from "/bin/bash" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/4l0gwflsw080gzmpn1wz0zrji036z7v9-opencv-4.0.0...
```

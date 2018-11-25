From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Sun, 25 Nov 2018 15:22:03 +0000
Message-ID: <51027.c441448189@nixpkgs.nixlore.dev>
In-Reply-To: <51027@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#issuecomment-441448189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51027&attempt_id=45116295-9d49-4f90-91b6-8a70696375bd)

Attempted: opencv4

Partial log (click to expand)
```
shrinking /nix/store/cbs8jd6imfvr19i0s17javjcnqv9qn8j-opencv-4.0.0/bin/opencv_version
shrinking /nix/store/cbs8jd6imfvr19i0s17javjcnqv9qn8j-opencv-4.0.0/bin/opencv_visualisation
shrinking /nix/store/cbs8jd6imfvr19i0s17javjcnqv9qn8j-opencv-4.0.0/bin/opencv_waldboost_detector
shrinking /nix/store/cbs8jd6imfvr19i0s17javjcnqv9qn8j-opencv-4.0.0/bin/opencv_annotation
shrinking /nix/store/cbs8jd6imfvr19i0s17javjcnqv9qn8j-opencv-4.0.0/bin/opencv_interactive-calibration
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cbs8jd6imfvr19i0s17javjcnqv9qn8j-opencv-4.0.0/lib  /nix/store/cbs8jd6imfvr19i0s17javjcnqv9qn8j-opencv-4.0.0/bin
patching script interpreter paths in /nix/store/cbs8jd6imfvr19i0s17javjcnqv9qn8j-opencv-4.0.0
/nix/store/cbs8jd6imfvr19i0s17javjcnqv9qn8j-opencv-4.0.0/bin/setup_vars_opencv4.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/cbs8jd6imfvr19i0s17javjcnqv9qn8j-opencv-4.0.0...
```

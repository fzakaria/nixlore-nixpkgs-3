From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: don't download ippicv if not enabled
Date: Sun, 25 Mar 2018 13:46:54 +0000
Message-ID: <37765.c375971785@nixpkgs.nixlore.dev>
In-Reply-To: <37765@nixpkgs.nixlore.dev>
References: <37765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37765#issuecomment-375971785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37765&attempt_id=26bde729-9933-42ad-bb19-d3ca49004e38)

Attempted: opencv3, python3Packages.opencv3

Partial log (click to expand)
```
shrinking /nix/store/hbgdjx5nkrjj9dfqdi1b83yi2bw15i69-opencv-3.4.1/bin/opencv_traincascade
shrinking /nix/store/hbgdjx5nkrjj9dfqdi1b83yi2bw15i69-opencv-3.4.1/bin/opencv_createsamples
shrinking /nix/store/hbgdjx5nkrjj9dfqdi1b83yi2bw15i69-opencv-3.4.1/bin/opencv_annotation
shrinking /nix/store/hbgdjx5nkrjj9dfqdi1b83yi2bw15i69-opencv-3.4.1/bin/opencv_visualisation
shrinking /nix/store/hbgdjx5nkrjj9dfqdi1b83yi2bw15i69-opencv-3.4.1/bin/opencv_interactive-calibration
shrinking /nix/store/hbgdjx5nkrjj9dfqdi1b83yi2bw15i69-opencv-3.4.1/bin/opencv_version
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hbgdjx5nkrjj9dfqdi1b83yi2bw15i69-opencv-3.4.1/lib  /nix/store/hbgdjx5nkrjj9dfqdi1b83yi2bw15i69-opencv-3.4.1/bin
patching script interpreter paths in /nix/store/hbgdjx5nkrjj9dfqdi1b83yi2bw15i69-opencv-3.4.1
checking for references to /build in /nix/store/hbgdjx5nkrjj9dfqdi1b83yi2bw15i69-opencv-3.4.1...
```

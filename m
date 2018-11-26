From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Mon, 26 Nov 2018 17:04:04 +0000
Message-ID: <51027.c441716902@nixpkgs.nixlore.dev>
In-Reply-To: <51027@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#issuecomment-441716902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51027&attempt_id=6f772962-d212-4dea-9345-863f625c3898)

Attempted: opencv4

Partial log (click to expand)
```
shrinking /nix/store/8d3721blyyvs1z8vi8n8ji9m1kjdlgij-opencv-4.0.0/lib/libopencv_bgsegm.so.4.0.0
shrinking /nix/store/8d3721blyyvs1z8vi8n8ji9m1kjdlgij-opencv-4.0.0/lib/libopencv_flann.so.4.0.0
shrinking /nix/store/8d3721blyyvs1z8vi8n8ji9m1kjdlgij-opencv-4.0.0/lib/libopencv_hfs.so.4.0.0
shrinking /nix/store/8d3721blyyvs1z8vi8n8ji9m1kjdlgij-opencv-4.0.0/lib/libopencv_text.so.4.0.0
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8d3721blyyvs1z8vi8n8ji9m1kjdlgij-opencv-4.0.0/lib  /nix/store/8d3721blyyvs1z8vi8n8ji9m1kjdlgij-opencv-4.0.0/bin
patching script interpreter paths in /nix/store/8d3721blyyvs1z8vi8n8ji9m1kjdlgij-opencv-4.0.0
/nix/store/8d3721blyyvs1z8vi8n8ji9m1kjdlgij-opencv-4.0.0/bin/setup_vars_opencv4.sh: interpreter directive changed from "/bin/bash" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/8d3721blyyvs1z8vi8n8ji9m1kjdlgij-opencv-4.0.0...
cannot link '/nix/store/.links/03q0mlbzwaw3aj67irglx79rbnnfyzsq1zgh3kmghrl5hdaf3p8a' to '/nix/store/8d3721blyyvs1z8vi8n8ji9m1kjdlgij-opencv-4.0.0/include/opencv4/opencv2/gapi/gcall.hpp': No space left on device
```

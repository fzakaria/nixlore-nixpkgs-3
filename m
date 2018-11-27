From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Tue, 27 Nov 2018 00:07:23 +0000
Message-ID: <51027.c441847871@nixpkgs.nixlore.dev>
In-Reply-To: <51027@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#issuecomment-441847871
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51027&attempt_id=5ab546fc-ba6f-4cf8-a4cc-187b92538bdd)

Attempted: opencv4

Partial log (click to expand)
```
shrinking /nix/store/z2x2bqafkn01df3k76sa96faxw8rj5jp-opencv-4.0.0/lib/libopencv_ml.so.4.0.0
shrinking /nix/store/z2x2bqafkn01df3k76sa96faxw8rj5jp-opencv-4.0.0/lib/libopencv_imgproc.so.4.0.0
shrinking /nix/store/z2x2bqafkn01df3k76sa96faxw8rj5jp-opencv-4.0.0/lib/libopencv_hdf.so.4.0.0
shrinking /nix/store/z2x2bqafkn01df3k76sa96faxw8rj5jp-opencv-4.0.0/lib/libopencv_flann.so.4.0.0
shrinking /nix/store/z2x2bqafkn01df3k76sa96faxw8rj5jp-opencv-4.0.0/lib/libopencv_core.so.4.0.0
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z2x2bqafkn01df3k76sa96faxw8rj5jp-opencv-4.0.0/lib  /nix/store/z2x2bqafkn01df3k76sa96faxw8rj5jp-opencv-4.0.0/bin
patching script interpreter paths in /nix/store/z2x2bqafkn01df3k76sa96faxw8rj5jp-opencv-4.0.0
/nix/store/z2x2bqafkn01df3k76sa96faxw8rj5jp-opencv-4.0.0/bin/setup_vars_opencv4.sh: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/z2x2bqafkn01df3k76sa96faxw8rj5jp-opencv-4.0.0...
```

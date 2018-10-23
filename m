From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] live555: 2018.02.28 -> 2018.10.17
Date: Tue, 23 Oct 2018 05:43:43 +0000
Message-ID: <48825.c432100736@nixpkgs.nixlore.dev>
In-Reply-To: <48825@nixpkgs.nixlore.dev>
References: <48825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48825#issuecomment-432100736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48825&attempt_id=0bd23e63-d7a9-4d2d-a955-21c4fcd342a8)

Attempted: vlc

Partial log (click to expand)
```
/nix/store/6bhz6w5paf7z1cpkb5awrlbkjhmxy290-vlc-3.0.4/share/vlc/utils/audio-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/6bhz6w5paf7z1cpkb5awrlbkjhmxy290-vlc-3.0.4/share/vlc/utils/gnome-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/6bhz6w5paf7z1cpkb5awrlbkjhmxy290-vlc-3.0.4/share/vlc/utils/video-vlc-default.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/6bhz6w5paf7z1cpkb5awrlbkjhmxy290-vlc-3.0.4/bin/nvlc: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/6bhz6w5paf7z1cpkb5awrlbkjhmxy290-vlc-3.0.4/bin/cvlc: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/6bhz6w5paf7z1cpkb5awrlbkjhmxy290-vlc-3.0.4/bin/rvlc: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/6bhz6w5paf7z1cpkb5awrlbkjhmxy290-vlc-3.0.4/bin/qvlc: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/6bhz6w5paf7z1cpkb5awrlbkjhmxy290-vlc-3.0.4...
postPatchMkspecs
/nix/store/6bhz6w5paf7z1cpkb5awrlbkjhmxy290-vlc-3.0.4
```

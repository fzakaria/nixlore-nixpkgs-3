From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: 4.3.5 -> 4.3.7
Date: Wed, 03 Oct 2018 12:01:22 +0000
Message-ID: <47738.c426610760@nixpkgs.nixlore.dev>
In-Reply-To: <47738@nixpkgs.nixlore.dev>
References: <47738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47738#issuecomment-426610760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47738&attempt_id=7370d344-17c5-4c31-86b0-8403ee53398a)

Attempted: pulseeffects

Partial log (click to expand)
```
shrinking /nix/store/cxm04a4hmff7g5h993xiapfmvnljhp2j-pulseeffects-4.3.7/lib/gstreamer-1.0/libgstpeautogain.so
shrinking /nix/store/cxm04a4hmff7g5h993xiapfmvnljhp2j-pulseeffects-4.3.7/lib/gstreamer-1.0/libgstpeadapter.so
shrinking /nix/store/cxm04a4hmff7g5h993xiapfmvnljhp2j-pulseeffects-4.3.7/lib/gstreamer-1.0/libgstpecrystalizer.so
shrinking /nix/store/cxm04a4hmff7g5h993xiapfmvnljhp2j-pulseeffects-4.3.7/lib/gstreamer-1.0/libgstpeconvolver.so
shrinking /nix/store/cxm04a4hmff7g5h993xiapfmvnljhp2j-pulseeffects-4.3.7/bin/.pulseeffects-wrapped
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cxm04a4hmff7g5h993xiapfmvnljhp2j-pulseeffects-4.3.7/lib  /nix/store/cxm04a4hmff7g5h993xiapfmvnljhp2j-pulseeffects-4.3.7/bin
patching script interpreter paths in /nix/store/cxm04a4hmff7g5h993xiapfmvnljhp2j-pulseeffects-4.3.7
checking for references to /build in /nix/store/cxm04a4hmff7g5h993xiapfmvnljhp2j-pulseeffects-4.3.7...
/nix/store/cxm04a4hmff7g5h993xiapfmvnljhp2j-pulseeffects-4.3.7
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmmp: 1.2.0 -> 1.2.1
Date: Fri, 20 Apr 2018 07:10:30 +0000
Message-ID: <39194.c383003094@nixpkgs.nixlore.dev>
In-Reply-To: <39194@nixpkgs.nixlore.dev>
References: <39194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39194#issuecomment-383003094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39194&attempt_id=54c082ba-a2b1-4212-b528-11d5d405cec6)

Attempted: qmmp

Partial log (click to expand)
```
shrinking /nix/store/gn2mclnj21wfyghijk0p8zq7kj30dn4c-qmmp-1.2.1/lib/qmmp/Transports/libmms.so
shrinking /nix/store/gn2mclnj21wfyghijk0p8zq7kj30dn4c-qmmp-1.2.1/lib/qmmp/Engines/libmplayer.so
shrinking /nix/store/gn2mclnj21wfyghijk0p8zq7kj30dn4c-qmmp-1.2.1/lib/qmmp/Ui/libskinned.so
shrinking /nix/store/gn2mclnj21wfyghijk0p8zq7kj30dn4c-qmmp-1.2.1/lib/qmmp/Ui/libqsui.so
shrinking /nix/store/gn2mclnj21wfyghijk0p8zq7kj30dn4c-qmmp-1.2.1/bin/qmmp
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gn2mclnj21wfyghijk0p8zq7kj30dn4c-qmmp-1.2.1/lib  /nix/store/gn2mclnj21wfyghijk0p8zq7kj30dn4c-qmmp-1.2.1/bin
patching script interpreter paths in /nix/store/gn2mclnj21wfyghijk0p8zq7kj30dn4c-qmmp-1.2.1
checking for references to /build in /nix/store/gn2mclnj21wfyghijk0p8zq7kj30dn4c-qmmp-1.2.1...
postPatchMkspecs
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.93 -> 2.4.94
Date: Fri, 07 Sep 2018 09:56:31 +0000
Message-ID: <46259.c419388356@nixpkgs.nixlore.dev>
In-Reply-To: <46259@nixpkgs.nixlore.dev>
References: <46259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46259#issuecomment-419388356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46259&attempt_id=2817d9f7-7837-4574-9e8f-28c2f9536a7e)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/ca8mlf23ypfk9f8108500x9479yf5hz8-libdrm-2.4.94-bin/bin/modetest
shrinking /nix/store/ca8mlf23ypfk9f8108500x9479yf5hz8-libdrm-2.4.94-bin/bin/proptest
shrinking /nix/store/ca8mlf23ypfk9f8108500x9479yf5hz8-libdrm-2.4.94-bin/bin/modeprint
shrinking /nix/store/ca8mlf23ypfk9f8108500x9479yf5hz8-libdrm-2.4.94-bin/bin/kms-universal-planes
shrinking /nix/store/ca8mlf23ypfk9f8108500x9479yf5hz8-libdrm-2.4.94-bin/bin/kms-steal-crtc
strip is /nix/store/61y59vmb9wy49kkm5pjzqgsihc05366g-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ca8mlf23ypfk9f8108500x9479yf5hz8-libdrm-2.4.94-bin/bin
patching script interpreter paths in /nix/store/ca8mlf23ypfk9f8108500x9479yf5hz8-libdrm-2.4.94-bin
checking for references to /build in /nix/store/ca8mlf23ypfk9f8108500x9479yf5hz8-libdrm-2.4.94-bin...
/nix/store/5hqsd760wbp76a7mqqwdxi2hal2654qz-libdrm-2.4.94
```

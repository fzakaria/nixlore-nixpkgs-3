From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.90 -> 2.4.91
Date: Sat, 31 Mar 2018 13:25:55 +0000
Message-ID: <38217.c377692882@nixpkgs.nixlore.dev>
In-Reply-To: <38217@nixpkgs.nixlore.dev>
References: <38217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38217#issuecomment-377692882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38217&attempt_id=4e6bf6d0-7fae-42d9-96b4-a46c7830fd03)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/wx5pjqcjb1ig7xx6vasyrbk7sy10z6y7-libdrm-2.4.91-bin/bin/kmstest
shrinking /nix/store/wx5pjqcjb1ig7xx6vasyrbk7sy10z6y7-libdrm-2.4.91-bin/bin/modeprint
shrinking /nix/store/wx5pjqcjb1ig7xx6vasyrbk7sy10z6y7-libdrm-2.4.91-bin/bin/modetest
shrinking /nix/store/wx5pjqcjb1ig7xx6vasyrbk7sy10z6y7-libdrm-2.4.91-bin/bin/proptest
shrinking /nix/store/wx5pjqcjb1ig7xx6vasyrbk7sy10z6y7-libdrm-2.4.91-bin/bin/kms-universal-planes
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wx5pjqcjb1ig7xx6vasyrbk7sy10z6y7-libdrm-2.4.91-bin/bin
patching script interpreter paths in /nix/store/wx5pjqcjb1ig7xx6vasyrbk7sy10z6y7-libdrm-2.4.91-bin
checking for references to /build in /nix/store/wx5pjqcjb1ig7xx6vasyrbk7sy10z6y7-libdrm-2.4.91-bin...
/nix/store/y7xyva8ra4r1frpkz42i7xxacnicyxc8-libdrm-2.4.91
```

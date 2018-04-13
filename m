From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.0.0-rc1 -> 2.0.0-rc2
Date: Fri, 13 Apr 2018 03:55:29 +0000
Message-ID: <38886.c381014486@nixpkgs.nixlore.dev>
In-Reply-To: <38886@nixpkgs.nixlore.dev>
References: <38886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38886#issuecomment-381014486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38886&attempt_id=eabfe52c-3f16-4bf0-b884-d943111ea953)

Attempted: freerdp

Partial log (click to expand)
```
  95 6151k    0     0  1264k      0
 0:00:05  0:00:
04  0:00:
01 1511k

100 6413k  100 6413k    0     0  1296k      0  0:00:
04  0:00:04 --:--:-- 1545k
unpacking source archive /tmp/nix-build-source.drv-0/2.0.0-rc2.tar.gz
output path ‘/nix/store/b9fszcp5wqmdmhbz25kp7z1igf34cxcs-source’ has r:sha256 hash ‘01cm9g4xqihnnc5d2w1zs8gabkv59p7fyjwi1cwpzv6s198xwbfs’ when ‘0330f5bxbsg3g3bxvmi1kcf9cs28i091l3ql46aqmb7xjdw3yhav’ was expected
cannot build derivation ‘/nix/store/qji639if6qw45vmrbiz6dscjdr1k7kdf-freerdp-2.0.0-rc2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/qji639if6qw45vmrbiz6dscjdr1k7kdf-freerdp-2.0.0-rc2.drv’ failed
```

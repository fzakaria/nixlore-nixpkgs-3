From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.websockets: 6.0 -> 7.0
Date: Fri, 09 Nov 2018 00:14:18 +0000
Message-ID: <49959.c437203763@nixpkgs.nixlore.dev>
In-Reply-To: <49959@nixpkgs.nixlore.dev>
References: <49959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49959#issuecomment-437203763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49959&attempt_id=284a1437-37bf-42af-937a-b600a7f09a5c)

Attempted: python36Packages.websockets

Partial log (click to expand)
```
/private/tmp/nix-build-python3.6-websockets-7.0.drv-0/websockets-7.0/dist /private/tmp/nix-build-python3.6-websockets-7.0.drv-0/websockets-7.0
Processing ./websockets-7.0-cp36-cp36m-macosx_10_6_x86_64.whl
Installing collected packages: websockets
Successfully installed websockets-7.0
/private/tmp/nix-build-python3.6-websockets-7.0.drv-0/websockets-7.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zgvx2w2qlqx2jdnr2vjlxp4xjq1q1fkp-python3.6-websockets-7.0/lib
patching script interpreter paths in /nix/store/zgvx2w2qlqx2jdnr2vjlxp4xjq1q1fkp-python3.6-websockets-7.0
/nix/store/zgvx2w2qlqx2jdnr2vjlxp4xjq1q1fkp-python3.6-websockets-7.0
```

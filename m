From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deluge: use mkEnableOption, add test
Date: Fri, 13 Apr 2018 07:42:18 +0000
Message-ID: <33679.c381052269@nixpkgs.nixlore.dev>
In-Reply-To: <33679@nixpkgs.nixlore.dev>
References: <33679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33679#issuecomment-381052269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33679&attempt_id=433a3c5e-b6d9-49ae-b3f5-d52cc76a1068)

Attempted: tests.deluge

Partial log (click to expand)
```
cannot build derivation '/nix/store/p32kp8k2hlxfcspx7zl6ly1lv63qna54-nixos-system-server-18.09.git.fbd4ae3.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/61xd5h32bjxly55vsb2rxynfakxxmcy7-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6rhyq8zyx4cxrnwh01g0181qk9fb9m7i-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d77xvm9vvfrb05wzzm2ip1aslfrvg8s7-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k6s19w4qvsgwpcgyzdjgp2k7g2zp9anr-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/28hydv7vyqpfvb2i0902mkpm4n5i7f3c-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hkvxn4llq0avpcwibz15pk86xvb4l1g5-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/s4b487xxc1br5zi4n3g0ys34byi51p8i-nixos-test-driver-deluge.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/n05hcj6fwx0a3ld3i49gvcxdcv3fk3fa-vm-test-run-deluge.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/n05hcj6fwx0a3ld3i49gvcxdcv3fk3fa-vm-test-run-deluge.drv' failed
```

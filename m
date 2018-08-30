From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 1.9.0 -> 1.11.0
Date: Thu, 30 Aug 2018 07:03:39 +0000
Message-ID: <45709.c417211910@nixpkgs.nixlore.dev>
In-Reply-To: <45709@nixpkgs.nixlore.dev>
References: <45709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45709#issuecomment-417211910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45709&attempt_id=e9f5199e-202f-4a42-92e7-007d42d30c52)

Attempted: protobuf3_6, python3.pkgs.tensorflow, python3.pkgs.tensorflow-tensorboard, python2.pkgs.tensorflow-tensorboard

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.tensorflow

Partial log (click to expand)
```
/private/tmp/nix-build-python2.7-tensorflow-tensorboard-1.10.0.drv-0
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k6ydn3vk0i07f2im7jips21fwfr40xak-python2.7-tensorflow-tensorboard-1.10.0/lib  /nix/store/k6ydn3vk0i07f2im7jips21fwfr40xak-python2.7-tensorflow-tensorboard-1.10.0/bin
patching script interpreter paths in /nix/store/k6ydn3vk0i07f2im7jips21fwfr40xak-python2.7-tensorflow-tensorboard-1.10.0
wrapping `/nix/store/k6ydn3vk0i07f2im7jips21fwfr40xak-python2.7-tensorflow-tensorboard-1.10.0/bin/tensorboard'...
/nix/store/kpawns8pc8n7l9bm1bampkgbdzxkln49-protobuf-3.6.1
/nix/store/305iabbn9da0bqkhpk4yi67xc71vh5c0-python3.6-tensorflow-1.10.1
/nix/store/avrvprkxba6s3pwwygqqp8gf0xr20190-python3.6-tensorflow-tensorboard-1.10.0
/nix/store/k6ydn3vk0i07f2im7jips21fwfr40xak-python2.7-tensorflow-tensorboard-1.10.0
```

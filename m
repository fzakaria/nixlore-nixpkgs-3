From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abootimg: init at 0.6
Date: Mon, 23 Apr 2018 12:04:57 +0000
Message-ID: <39362.c383551448@nixpkgs.nixlore.dev>
In-Reply-To: <39362@nixpkgs.nixlore.dev>
References: <39362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39362#issuecomment-383551448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39362&attempt_id=25701f26-aefc-4f1e-94a2-bf1983d99f86)

Attempted: abootimg

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hjgzr3z5g7lmqf5hk18jylhhp16nsq77-abootimg-0.6
shrinking /nix/store/hjgzr3z5g7lmqf5hk18jylhhp16nsq77-abootimg-0.6/bin/abootimg
gzipping man pages under /nix/store/hjgzr3z5g7lmqf5hk18jylhhp16nsq77-abootimg-0.6/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hjgzr3z5g7lmqf5hk18jylhhp16nsq77-abootimg-0.6/bin
patching script interpreter paths in /nix/store/hjgzr3z5g7lmqf5hk18jylhhp16nsq77-abootimg-0.6
/nix/store/hjgzr3z5g7lmqf5hk18jylhhp16nsq77-abootimg-0.6/bin/.abootimg-pack-initrd-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/hjgzr3z5g7lmqf5hk18jylhhp16nsq77-abootimg-0.6/bin/.abootimg-unpack-initrd-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/hjgzr3z5g7lmqf5hk18jylhhp16nsq77-abootimg-0.6...
/nix/store/hjgzr3z5g7lmqf5hk18jylhhp16nsq77-abootimg-0.6
```

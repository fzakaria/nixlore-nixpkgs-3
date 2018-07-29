From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Sun, 29 Jul 2018 11:35:40 +0000
Message-ID: <44137.c408670303@nixpkgs.nixlore.dev>
In-Reply-To: <44137@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#issuecomment-408670303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44137&attempt_id=f690e6c1-4d9b-461b-8cee-3d4e222baeba)

Attempted: blsd, libgit2_0_27

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qp5vgmhc3maflj4zrqg74g0g5sfn467s-blsd-2017-07-27-bin
shrinking /nix/store/qp5vgmhc3maflj4zrqg74g0g5sfn467s-blsd-2017-07-27-bin/bin/blsd
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qp5vgmhc3maflj4zrqg74g0g5sfn467s-blsd-2017-07-27-bin/bin
patching script interpreter paths in /nix/store/qp5vgmhc3maflj4zrqg74g0g5sfn467s-blsd-2017-07-27-bin
checking for references to /build in /nix/store/qp5vgmhc3maflj4zrqg74g0g5sfn467s-blsd-2017-07-27-bin...
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
/nix/store/qp5vgmhc3maflj4zrqg74g0g5sfn467s-blsd-2017-07-27-bin
/nix/store/74ij41lhdy5qpdwn8n10p22fn2d9xhqf-libgit2-0.27.3
```
